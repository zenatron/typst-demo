// ================================================================
// SETUP & GLOBAL RULES
// ================================================================
#set document(title: "The Comprehensive Typst Showcase", author: "GitHub Copilot")
#set page(
  paper: "us-letter",
  margin: (x: 1in, y: 1.2in),
  header: context [
    #set text(size: 9pt, fill: luma(120))
    #smallcaps[The Comprehensive Typst Showcase]
    #h(1fr)
    Section #counter(heading).display("1.1")
  ],
  footer: context [
    #set text(size: 9pt, fill: luma(120))
    #datetime.today().display("[month repr:short] [day], [year]")
    #h(1fr)
    Page #counter(page).display() of #counter(page).final().first()
  ],
)
#set text(size: 11pt)
#set heading(numbering: "1.1.")
#set math.equation(numbering: "(1)")
#set par(justify: true, leading: 0.75em)
#show link: it => text(fill: rgb("#0366d6"))[#it]
#show "Typst": smallcaps

// ================================================================
// REUSABLE COMPONENTS
// ================================================================

#let callout(body, title: "Note", color: blue) = block(
  fill: color.lighten(90%),
  stroke: (left: 3pt + color),
  inset: (left: 0.8em, right: 0.8em, top: 0.6em, bottom: 0.6em),
  width: 100%, radius: (right: 3pt),
)[#text(fill: color, weight: "bold")[#title] \ #body]

#let theorem-counter = counter("theorem")
#let theorem(body, name: none) = {
  theorem-counter.step()
  block(fill: rgb("#eef4fb"), stroke: (left: 3pt + rgb("#2a6db5")),
    inset: 0.8em, radius: (right: 3pt), width: 100%)[
    #text(weight: "bold", fill: rgb("#2a6db5"))[
      Theorem #context theorem-counter.display()#if name != none [ (#name)]
    ] \ #body
  ]
}
#let proof(body) = block(inset: (left: 1.5em), width: 100%)[_Proof._ #body #h(1fr) $square$]

#let badge(content, color: eastern) = box(
  fill: color, inset: (x: 6pt, y: 3pt), radius: 10pt,
)[#text(fill: white, size: 9pt, weight: "bold")[#content]]

#let example-counter = counter("example")
#let example(body) = {
  example-counter.step()
  block(inset: 0.8em, stroke: 0.5pt + gray, radius: 3pt, width: 100%)[
    #text(weight: "bold")[Example #context example-counter.display(): ]#body
  ]
}

// ================================================================
// TITLE PAGE
// ================================================================
#set page(numbering: none, fill: rgb("#0d1117"))

// Decorative background geometry (drawn first = behind content)
#place(top + left, dx: -80pt, dy: -80pt,
  rotate(22deg, rect(width: 290pt, height: 290pt, radius: 20pt,
    fill: rgb("#1e3a5f").transparentize(40%))))
#place(bottom + right, dx: 80pt, dy: 80pt,
  rotate(-18deg, rect(width: 260pt, height: 260pt, radius: 20pt,
    fill: rgb("#2d1b4e").transparentize(40%))))
#place(top + right, dx: -15pt, dy: 120pt,
  rotate(42deg, rect(width: 100pt, height: 100pt, radius: 8pt,
    fill: rgb("#0e4b3a").transparentize(50%))))
#place(bottom + left, dx: 25pt, dy: -90pt,
  rotate(-32deg, rect(width: 140pt, height: 140pt, radius: 12pt,
    fill: rgb("#7c2d12").transparentize(50%))))

#align(center + horizon)[
  #line(length: 44pt, stroke: (paint: rgb("#f97316"), thickness: 3pt, cap: "round"))
  #v(1.4em)
  #text(size: 38pt, weight: "black", fill: white)[The Comprehensive]
  #v(0.15em)
  #text(size: 38pt, weight: "black", fill: rgb("#fb923c"))[Typst Showcase]
  #v(1.3em)
  #text(size: 10.5pt, fill: rgb("#64748b"), tracking: 0.14em)[
    A DEEP TOUR OF EVERY CAPABILITY TYPST HAS TO OFFER
  ]
  #v(3em)
  #line(length: 160pt, stroke: 0.5pt + rgb("#1e293b"))
  #v(1.8em)
  #badge("Open Source",     color: rgb("#15803d")) #h(0.5em)
  #badge("PDF-Native",      color: rgb("#0369a1")) #h(0.5em)
  #badge("Turing Complete", color: rgb("#6d28d9")) #h(0.5em)
  #badge("Lightning Fast",  color: rgb("#c2410c"))
]
#pagebreak()

// ================================================================
// TABLE OF CONTENTS
// ================================================================
#set page(numbering: "i", fill: white)
#counter(page).update(1)
#outline(depth: 3, indent: auto, title: [Table of Contents])
#pagebreak()

// ================================================================
// MAIN CONTENT
// ================================================================
#set page(numbering: "1")
#counter(page).update(1)

= Typography & Text Styling

== Inline Formatting

Every formatting primitive you could need:

- *Bold*, _italic_, *_bold italic_*, `monospaced inline code`
- #underline[Standard underline], #underline(stroke: 2pt + red, offset: 3pt)[thick red underline]
- #strike[strikethrough], #strike(stroke: 1.5pt + blue)[blue strikethrough]
- #overline[overline], #highlight(fill: yellow)[yellow highlight], #highlight(fill: green.lighten(50%))[green highlight]
- Superscript: E=mc#super[2], Subscript: H#sub[2]O, CO#sub[2]
- #text(fill: red)[Red], #text(fill: eastern)[Teal], #text(fill: purple)[Purple]
- #text(fill: gradient.linear(red, green, blue))[Gradient-filled text!]
- #smallcaps[Small Capitals], #lower[FORCED LOWERCASE], #upper[forced uppercase]

== Font Sizes & Weights

#grid(columns: (1fr, 1fr), gutter: 1.5em,
  [*Sizes:* #for sz in (8pt, 10pt, 12pt, 14pt, 18pt, 24pt, 32pt) [
    #block(above: 2pt)[#text(size: sz)[#sz]]
  ]],
  [*Weights:* #for (name, w) in (
    ("Thin","thin"),("Light","light"),("Regular","regular"),
    ("Medium","medium"),("SemiBold","semibold"),
    ("Bold","bold"),("ExtraBold","extrabold"),("Black","black"),
  ) [#block(above: 2pt)[#text(weight: w)[#name]]]]
)

== Paragraph Controls

*Justified, tight leading (0.65em):*
#par(justify: true, leading: 0.65em)[
  The quick brown fox jumps over the lazy dog. Pack my box with five dozen liquor jugs. How
  vexingly quick daft zebras jump. The five boxing wizards jump quickly. Sphinx of black quartz.
]

*Ragged-right, loose leading (1.4em):*
#par(justify: false, leading: 1.4em)[
  The quick brown fox jumps over the lazy dog. Pack my box with five dozen liquor jugs.
  How vexingly quick daft zebras jump.
]

*First-line indent (2em):*
#par(first-line-indent: 2em, justify: true)[
  This paragraph has a 2em first-line indent, common in books and formal documents. The rest of
  the lines begin at the normal margin — a subtle detail that signals a new paragraph without
  needing extra vertical space.
]
#par(first-line-indent: 2em, justify: true)[
  This second paragraph also carries the same indent, demonstrating how it looks across
  multiple consecutive paragraphs. Typst applies the rule automatically to every paragraph.
]

== Show Rules & Global Transforms

=== Scoped Show Rule on Headings
#[
  #show heading.where(level: 4): it => block(
    fill: eastern.lighten(85%), stroke: (left: 3pt + eastern),
    inset: (x: 0.8em, y: 0.5em), radius: (right: 3pt), width: 100%,
  )[#it.body]

  ==== Level-4 heading — styled by a local show rule
  ==== This one too — the rule fires automatically

  The rule is scoped to this `#[...]` block and does *not* affect other headings.
]

=== Show Rule on Inline Code
#[
  #show raw.where(block: false): box.with(
    fill: luma(240), inset: (x: 4pt, y: 2pt), outset: (y: 2pt), radius: 2pt,
  )
  Now `every` inline `code snippet` gets a `pill-shaped` background automatically.
]

=== Text Replacement Show Rule
The global `#show "Typst": smallcaps` at the top transforms every occurrence of
"Typst" into small caps. The word Typst appears many times in this document and
is always formatted consistently, without any manual intervention.

== Color System

*Named palette:*
#grid(columns: (1fr,)*9, gutter: 4pt,
  ..("red","orange","yellow","green","teal","eastern","blue","purple","maroon").map(n => {
    let c = eval(n)
    stack(spacing: 3pt, rect(fill: c, height: 28pt, width: 100%, radius: 3pt),
      align(center, text(size: 7pt)[#n]))
  })
)

*Blue gradient (10 tints):*
#grid(columns: (1fr,)*10, gutter: 3pt,
  ..range(1,11).map(i => rect(fill: blue.lighten(100% - i*10%), height: 20pt, width: 100%, radius: 2pt))
)

*Color space table:*
#table(
  columns: (auto, auto, 2fr), stroke: 0.5pt + luma(200), inset: 0.5em,
  [*Space*],[*Swatch*],[*Syntax*],
  [RGB hex],  box(fill: rgb("#e63946"), width: 1.5em, height: 1em, radius: 2pt), [`rgb("#e63946")`],
  [RGB func], box(fill: rgb(41,182,246), width: 1.5em, height: 1em, radius: 2pt), [`rgb(41, 182, 246)`],
  [CMYK],     box(fill: cmyk(0%,60%,100%,0%), width: 1.5em, height: 1em, radius: 2pt), [`cmyk(0%, 60%, 100%, 0%)`],
  [Luma],     box(fill: luma(160), width: 1.5em, height: 1em, radius: 2pt), [`luma(160)`],
  [HSL],      box(fill: color.hsl(270deg,70%,55%), width: 1.5em, height: 1em, radius: 2pt), [`color.hsl(270deg, 70%, 55%)`],
  [Oklab],    box(fill: oklab(65%,0.1,-0.1), width: 1.5em, height: 1em, radius: 2pt), [`oklab(65%, 0.1, -0.1)`],
)

= Lists & Definitions

== Unordered Lists

*Standard nested:*
- First level
  - Second level
    - Third level deep
  - Back to second
- Another top-level item

*Custom markers (arrows):*
#list(marker: [#text(fill: eastern)[→]])[Alpha][Beta][Gamma][Delta]

*Tiered custom markers:*
#list(marker: (sym.bullet, sym.circle, sym.triangle.r))[
  Bullet (level 1)
  - Circle (level 2)
    - Triangle (level 3)
]

== Ordered Lists

#grid(columns: (1fr,1fr,1fr), gutter: 1em,
  [*Arabic:* + First + Second + Third],
  [*Alphabetic:* #enum(numbering: "a.")[First][Second][Third]],
  [*Roman:* #enum(numbering: "I.")[First][Second][Third]],
)

*Nested with continuation:*
+ First
+ Second
  + Sub A
  + Sub B
+ Third (auto-continues at 3)

== Term / Definition Lists

/ *Algorithm*: A finite, ordered set of instructions for solving a class of problems.
/ *Big-O Notation*: Mathematical notation for asymptotic behavior, used to classify algorithm efficiency.
/ *Heuristic*: A practical approach that is not guaranteed optimal but sufficient for the goal.
/ *Memoization*: An optimization where function results are cached to avoid redundant computation.
/ *Currying*: Transforming a function with multiple arguments into a chain of single-argument functions.

= Advanced Mathematics

== Calculus & Analysis

*Fundamental theorem of calculus:*
$ integral_a^b f'(x) dif x = f(b) - f(a) $

*Taylor series and Euler's number:*
$ e^x = sum_(n=0)^oo x^n / n! = 1 + x + x^2/2! + x^3/3! + dots.c $

*Gradient, divergence, curl:*
$ gradient f = (partial f)/(partial x) hat(i) + (partial f)/(partial y) hat(j) + (partial f)/(partial z) hat(k) $
$ "div" bold(F) = (partial F_x)/(partial x) + (partial F_y)/(partial y) + (partial F_z)/(partial z), quad
  "curl" bold(F) = nabla times bold(F) $

*Fourier transform pair:*
$ hat(f)(xi) = integral_(-oo)^(oo) f(x) e^(-2 pi i x xi) dif x, quad
  f(x) = integral_(-oo)^(oo) hat(f)(xi) e^(2 pi i x xi) dif xi $

*Green's theorem:*
$ integral.cont_C (P dif x + Q dif y) = integral.double_D ((partial Q)/(partial x) - (partial P)/(partial y)) dif A $

== Linear Algebra

*Eigenvalue equation and characteristic polynomial:*
$ A bold(v) = lambda bold(v) quad => quad det(A - lambda I) = 0 $

*Augmented matrix row reduction:*
$ mat(augment: #3,
  1, 2, -1, 4;
  0, 3,  2, 11;
  0, 0,  1, 3;
) tilde.op mat(augment: #3,
  1, 0, 0, 1;
  0, 1, 0, 2;
  0, 0, 1, 3;
) $

*3×3 determinant (cofactor expansion):*
$ det mat(a, b, c; d, e, f; g, h, i) = a(e i - f h) - b(d i - f g) + c(d h - e g) $

*SVD and pseudoinverse:*
$ A = U Sigma V^top, quad A^+ = V Sigma^+ U^top $

== Statistics & Probability

*Normal distribution PDF:*
$ f(x | mu, sigma^2) = 1/(sigma sqrt(2 pi)) exp(-(x-mu)^2/(2 sigma^2)) $

*Bayes' theorem (full form):*
$ P(A|B) = (P(B|A) P(A)) / (sum_k P(B|A_k) P(A_k)) $

*Central limit theorem (informal):*
$ sqrt(n)(overline(X)_n - mu) arrow.r cal(N)(0, sigma^2) quad "as" n -> oo $

== Aligned Derivations & Piecewise

*Completing the square:*
$ x^2 + b x           &= -c \
  x^2 + b x + b^2/4   &= b^2/4 - c \
  (x + b/2)^2         &= (b^2-4c)/4 \
  x                   &= (-b plus.minus sqrt(b^2-4c)) / 2 $

*Three-branch piecewise:*
$ f(x) = cases(
  x^2     & "if" x >= 1,
  2x - 1  & "if" 0 <= x < 1,
  e^x - 2 & "if" x < 0,
) $

*System of three equations:*
$ 3x + 2y - z &= 7 \
    x -  y + 4z &= -2 \
  2x + 3y +  z &= 8 $

== Annotated Equations

*Underbrace and overbrace:*
$ overbrace(a_1 + dots.c + a_k, k " terms") + underbrace(a_(k+1) + dots.c + a_n, n-k " terms") $

*Annotated Einstein field equations:*
$ underbrace(R_(mu nu),"Ricci") - 1/2 underbrace(R g_(mu nu),"scalar curv.") +
  underbrace(Lambda g_(mu nu),"cosm. const.") = (8 pi G)/c^4 underbrace(T_(mu nu),"stress-energy") $

*Stirling's approximation with error terms:*
$ ln(n!) = underbrace(n ln n - n,"dominant") + underbrace(1/2 ln(2 pi n),"correction") + underbrace(O(1/n),"error") $

== Symbol Gallery

*Greek letters:*
$ alpha, beta, gamma, delta, epsilon, zeta, eta, theta, iota, kappa, lambda, mu,
  nu, xi, pi, rho, sigma, tau, upsilon, phi, chi, psi, omega $
$ Gamma, Delta, Theta, Lambda, Xi, Pi, Sigma, Upsilon, Phi, Psi, Omega $

*Arrows:*
$ arrow.r, arrow.l, arrow.r.double, arrow.l.r, arrow.t.b, arrow.squiggly, arrow.twohead, arrow.hook $

*Logic & sets:*
$ forall x in RR, exists delta > 0 : |x| < delta => |f(x)| < epsilon $
$ A union B, quad A inter B, quad A without B, quad A subset.eq B, quad not P, quad P and Q, quad P or Q $

== Theorem Environments

#theorem(name: "Pythagorean Theorem")[
  In a right triangle with legs $a$, $b$ and hypotenuse $c$: $a^2 + b^2 = c^2$
]
#proof[
  Arrange four congruent right triangles inside a square of side $a+b$. The inner
  square has area $c^2 = (a+b)^2 - 2 a b = a^2 + b^2$.
]

#theorem(name: "Euler's Identity")[
  $ e^(i pi) + 1 = 0 $
  This single equation unites the five most fundamental constants in mathematics.
]

#theorem(name: "Fundamental Theorem of Algebra")[
  Every non-constant polynomial $p(z) = a_n z^n + dots.c + a_0$ with $a_n != 0$
  has at least one root $z_0 in CC$.
]

= Layout & Structure

== Multi-Column

*Two columns, auto-balanced:*
#columns(2, gutter: 1.5em)[
  Column one. Typst's `#columns` block automatically flows content into balanced
  columns. This is perfect for academic papers and newsletters.

  More content to fill the first column so the balance is visible in the output.
  #colbreak()
  Column two, forced by `#colbreak()`. After the break, content continues here.
  You have complete control over where columns split.
]

*Three columns:*
#columns(3, gutter: 1em)[
  Short column one.
  #colbreak()
  Column two has more content to illustrate how Typst handles unequal content lengths.
  #colbreak()
  Column three. Three-column layouts are common in newspapers and newsletters.
]

== Advanced Grids

*Fractional columns:*
#grid(columns: (1fr, 2fr, 1fr), gutter: 6pt,
  grid.cell(fill: eastern,        inset: 0.6em)[#text(fill: white, weight: "bold")[1fr]],
  grid.cell(fill: blue,           inset: 0.6em)[#text(fill: white, weight: "bold")[2fr — twice as wide]],
  grid.cell(fill: purple,         inset: 0.6em)[#text(fill: white, weight: "bold")[1fr]],
  rect(fill: eastern.lighten(80%), width: 100%, height: 50pt)[Body A],
  rect(fill: blue.lighten(80%),   width: 100%, height: 50pt)[Body B],
  rect(fill: purple.lighten(80%), width: 100%, height: 50pt)[Body C],
)

*Row + column spanning:*
#grid(columns: (1fr,1fr,1fr), gutter: 4pt,
  grid.cell(colspan: 3, fill: maroon.lighten(75%), inset: 0.6em, align: center)[
    *Header spanning all 3 columns*
  ],
  grid.cell(rowspan: 2, fill: eastern.lighten(80%), inset: 0.6em, align: center)[
    Tall \ (rowspan 2)
  ],
  grid.cell(fill: luma(240), inset: 0.6em)[Row 2, Col 2],
  grid.cell(fill: luma(240), inset: 0.6em)[Row 2, Col 3],
  grid.cell(fill: luma(230), inset: 0.6em)[Row 3, Col 2],
  grid.cell(fill: luma(230), inset: 0.6em)[Row 3, Col 3],
)

== Tables

*Alternating-row styled table:*
#align(center)[
  #table(
    columns: (auto, 1fr, 1fr, auto),
    align: (left, center, center, right),
    fill: (col, row) => if row == 0 { eastern } else if calc.odd(row) { luma(247) } else { white },
    stroke: 0.5pt + luma(190), inset: 0.6em,
    table.header(
      text(fill: white, weight: "bold")[Language],
      text(fill: white, weight: "bold")[Paradigm],
      text(fill: white, weight: "bold")[Typing],
      text(fill: white, weight: "bold")[Year],
    ),
    [Rust],    [Systems],        [Static, strong], [2015],
    [Python],  [Multi-paradigm], [Dynamic],        [1991],
    [Haskell], [Functional],     [Static, strong], [1990],
    [Typst],   [Markup+Script],  [Dynamic],        [2023],
    [Julia],   [Scientific],     [Dynamic, JIT],   [2012],
  )
]

*Spanning cells (quarterly report):*
#align(center)[
  #table(
    columns: (1fr,1fr,1fr,1fr), stroke: 0.5pt + gray,
    inset: (x: 0.8em, y: 0.5em),
    table.cell(colspan: 4, fill: gray.lighten(40%), align: center)[*FY 2024 Sales*],
    table.cell(colspan: 2, fill: eastern.lighten(70%), align: center)[*H1*],
    table.cell(colspan: 2, fill: blue.lighten(70%),   align: center)[*H2*],
    table.cell(fill: eastern.lighten(85%), align: center)[*Q1*],
    table.cell(fill: eastern.lighten(85%), align: center)[*Q2*],
    table.cell(fill: blue.lighten(85%),   align: center)[*Q3*],
    table.cell(fill: blue.lighten(85%),   align: center)[*Q4*],
    [\$120k],[\$145k],[\$98k],[\$210k],
    table.cell(colspan: 2, fill: eastern.lighten(90%), align: center)[H1: *\$265k*],
    table.cell(colspan: 2, fill: blue.lighten(90%),   align: center)[H2: *\$308k*],
    table.cell(colspan: 4, fill: luma(235), align: center)[Grand Total: *\$573k* — #text(fill: green.darken(20%))[+14% YoY]],
  )
]

*Programmatic heatmap:*
#let hmap = ((9,2,6,1,8),(3,7,5,4,10),(6,1,9,8,2),(4,10,3,7,5))
#align(center)[
  #table(columns: 5, stroke: none, inset: 0.5em,
    ..hmap.flatten().map(v =>
      table.cell(fill: eastern.lighten((10 - v) * 10%))[
        #text(fill: white, weight: "bold", size: 10pt)[#v]
      ]
    )
  )
]

== Absolute Positioning

#box(height: 100pt, width: 100%, radius: 5pt, clip: true)[
  #place(top, rect(width: 100%, height: 100pt,
    fill: gradient.linear(eastern.lighten(70%), purple.lighten(70%), angle: 135deg)))
  #place(top + left,   dx: 10pt, dy: 10pt)[*Top Left*]
  #place(top + right,  dx: -10pt, dy: 10pt)[*Top Right*]
  #place(center)[#text(size: 16pt, weight: "bold")[Center]]
  #place(bottom + left,  dx: 10pt, dy: -10pt)[#text(fill: luma(50))[Bottom Left]]
  #place(bottom + right, dx: -10pt, dy: -10pt)[#text(fill: luma(50))[Bottom Right]]
]

= Graphics & Drawing

== Basic Shapes

#align(center)[
  #grid(columns: 5, gutter: 1.5em, align: center + horizon,
    stack(spacing: 4pt,
      circle(radius: 24pt, fill: red.lighten(30%), stroke: 2pt + red),
      text(size: 8pt)[Circle]),
    stack(spacing: 4pt,
      ellipse(width: 60pt, height: 30pt, fill: orange.lighten(30%), stroke: 2pt + orange),
      text(size: 8pt)[Ellipse]),
    stack(spacing: 4pt,
      rect(width: 48pt, height: 48pt, fill: green.lighten(30%), stroke: 2pt + green, radius: 8pt),
      text(size: 8pt)[Rounded Rect]),
    stack(spacing: 4pt,
      polygon(fill: blue.lighten(30%), stroke: 2pt + blue,
        (24pt,0pt),(48pt,41.6pt),(0pt,41.6pt)),
      text(size: 8pt)[Triangle]),
    stack(spacing: 4pt,
      polygon(fill: purple.lighten(30%), stroke: 2pt + purple,
        (24pt,0pt),(48pt,18pt),(39pt,48pt),(9pt,48pt),(0pt,18pt)),
      text(size: 8pt)[Pentagon]),
  )
]

== Stroke Styles

#stack(spacing: 0.8em,
  line(length: 100%, stroke: 1pt + black),
  line(length: 100%, stroke: (paint: red,    thickness: 2pt, dash: "dashed")),
  line(length: 100%, stroke: (paint: blue,   thickness: 2pt, dash: "dotted")),
  line(length: 100%, stroke: (paint: green,  thickness: 3pt, dash: "dash-dotted")),
  line(length: 100%, stroke: (paint: purple, thickness: 2pt,
    dash: (array: (8pt,3pt,2pt,3pt), phase: 0pt))),
)
#text(size: 8pt, fill: luma(100))[Solid · Dashed · Dotted · Dash-dotted · Custom pattern]

== Gradients

#grid(columns: 3, gutter: 1em,
  figure(rect(width: 100%, height: 60pt, radius: 5pt,
    fill: gradient.linear(red, orange, yellow, green, blue, purple)),
    caption: [Linear]),
  figure(rect(width: 100%, height: 60pt, radius: 5pt,
    fill: gradient.radial(white, eastern, focal-center: (30%,30%), focal-radius: 5%)),
    caption: [Radial]),
  figure(rect(width: 100%, height: 60pt, radius: 5pt,
    fill: gradient.conic(red, yellow, green, blue, purple, red)),
    caption: [Conic]),
)

*Gradient text and shapes:*
#align(center)[
  #text(size: 28pt, weight: "black", fill: gradient.linear(..color.map.rainbow))[Rainbow Text!]
]
#align(center)[
  #grid(columns: 3, gutter: 2em,
    circle(radius: 28pt, fill: gradient.radial(white, red, focal-center: (35%,35%), focal-radius: 5%)),
    rect(width: 56pt, height: 56pt, radius: 5pt, fill: gradient.linear(eastern, blue, angle: 45deg)),
    polygon(fill: gradient.conic(yellow, orange, red),
      (28pt,0pt),(56pt,48.5pt),(0pt,48.5pt)),
  )
]

== Patterns & Textures

*Crosshatch:*
#rect(width: 100%, height: 50pt, radius: 4pt,
  fill: tiling(size: (12pt,12pt), relative: "parent")[
    #place(line(start: (0pt,0pt),  end: (12pt,12pt), stroke: 0.8pt + eastern.lighten(40%)))
    #place(line(start: (12pt,0pt), end: (0pt,12pt),  stroke: 0.8pt + eastern.lighten(40%)))
  ])

*Dot grid:*
#rect(width: 100%, height: 50pt, radius: 4pt,
  fill: tiling(size: (10pt,10pt), relative: "parent")[
    #place(center, circle(radius: 1.5pt, fill: eastern.lighten(30%)))
  ])

*Diagonal stripes:*
#rect(width: 100%, height: 50pt, radius: 4pt,
  fill: tiling(size: (8pt,8pt), relative: "parent")[
    #place(rect(width: 4pt, height: 100pt, fill: purple.lighten(70%)))
  ])

== Bezier Curves

#grid(columns: 2, gutter: 1.2em,

  // 1 — Wave ribbon: return path mirrors top path shifted +30pt in y (same phase)
  stack(spacing: 4pt,
    align(center, curve(stroke: eastern + 2pt, fill: eastern.lighten(88%),
      curve.move((0pt, 55pt)),
      curve.cubic((20pt, 5pt),    (40pt, 5pt),    (60pt, 55pt)),
      curve.cubic((80pt, 105pt),  (100pt, 105pt), (120pt, 55pt)),
      curve.cubic((140pt, 5pt),   (160pt, 5pt),   (180pt, 55pt)),
      curve.line((180pt, 85pt)),
      curve.cubic((160pt, 35pt),  (140pt, 35pt),  (120pt, 85pt)),
      curve.cubic((100pt, 135pt), (80pt, 135pt),  (60pt, 85pt)),
      curve.cubic((40pt, 35pt),   (20pt, 35pt),   (0pt, 85pt)),
      curve.close(),
    )),
    align(center, text(size: 8pt, fill: luma(100))[Sine wave ribbon]),
  ),

  // 2 — Heart: two symmetric lobes meeting at a top notch
  stack(spacing: 4pt,
    align(center, curve(stroke: red.darken(10%) + 2pt, fill: red.lighten(72%),
      curve.move((105pt, 40pt)),
      curve.cubic((135pt, 10pt),  (190pt, 10pt),  (190pt, 55pt)),
      curve.cubic((190pt, 95pt),  (145pt, 118pt), (105pt, 130pt)),
      curve.cubic((65pt, 118pt),  (20pt, 95pt),   (20pt, 55pt)),
      curve.cubic((20pt, 10pt),   (75pt, 10pt),   (105pt, 40pt)),
      curve.close(),
    )),
    align(center, text(size: 8pt, fill: luma(100))[Heart]),
  ),

  // 3 — Weird Circle
  stack(spacing: 4pt,
    align(center, curve(stroke: rgb("#f59e0b") + 2pt, fill: rgb("#fef3c7"),
      curve.move((138pt, 20pt)),
      curve.cubic((80pt, 5pt),    (30pt, 40pt),   (30pt, 78pt)),
      curve.cubic((30pt, 116pt),  (80pt, 151pt),  (138pt, 136pt)),
      curve.cubic((180pt, 136pt), (188pt, 110pt), (188pt, 78pt)),
      curve.cubic((188pt, 46pt),  (180pt, 20pt),  (138pt, 20pt)),
      curve.close(),
    )),
    align(center, text(size: 8pt, fill: luma(100))[Weird Circle]),
  ),

  // 4 — Teardrop: sharp tip at top, two symmetric cubics meeting at rounded base
  stack(spacing: 4pt,
    align(center, curve(stroke: rgb("#3b82f6") + 2pt, fill: rgb("#bfdbfe"),
      curve.move((105pt, 8pt)),
      curve.cubic((158pt, 8pt),   (195pt, 68pt),  (105pt, 138pt)),
      curve.cubic((15pt, 68pt),   (52pt, 8pt),    (105pt, 8pt)),
      curve.close(),
    )),
    align(center, text(size: 8pt, fill: luma(100))[Teardrop]),
  ),
)

== Transformations

#align(center)[
  #grid(columns: 4, gutter: 2em, align: center + horizon,
    stack(spacing: 4pt,
      rect(width: 44pt, height: 44pt, fill: eastern, radius: 4pt),
      text(size: 9pt)[Original]),
    stack(spacing: 4pt,
      rotate(30deg, rect(width: 44pt, height: 44pt, fill: red.lighten(20%), radius: 4pt)),
      text(size: 9pt)[Rotated 30°]),
    stack(spacing: 4pt,
      scale(x: 160%, y: 60%, rect(width: 44pt, height: 44pt, fill: green.lighten(20%), radius: 4pt)),
      text(size: 9pt)[Scaled 160×60%]),
    stack(spacing: 4pt,
      box(width: 60pt, height: 60pt)[
        #move(dx: 12pt, dy: -8pt, rect(width: 44pt, height: 44pt, fill: purple.lighten(20%), radius: 4pt))
      ],
      text(size: 9pt)[Moved +12, −8]),
  )
]

*Chained transforms:*
#align(center)[
  #rotate(-12deg)[#scale(130%)[
    #text(size: 18pt, weight: "bold", fill: gradient.linear(orange, red))[Scaled + Rotated]
  ]]
]

= Code Blocks

== Rust
```rust
use std::collections::HashMap;

fn fibonacci(n: u64, memo: &mut HashMap<u64, u64>) -> u64 {
    if n <= 1 { return n; }
    if let Some(&v) = memo.get(&n) { return v; }
    let result = fibonacci(n - 1, memo) + fibonacci(n - 2, memo);
    memo.insert(n, result);
    result
}

fn main() {
    let mut memo = HashMap::new();
    (0..=10).for_each(|i| println!("fib({i}) = {}", fibonacci(i, &mut memo)));
}
```

== Python
```python
from dataclasses import dataclass, field
from typing import Iterator

@dataclass
class BinaryTree:
    value: int
    left:  "BinaryTree | None" = field(default=None)
    right: "BinaryTree | None" = field(default=None)

    def insert(self, val: int) -> None:
        if val < self.value:
            if self.left:  self.left.insert(val)
            else:          self.left = BinaryTree(val)
        else:
            if self.right: self.right.insert(val)
            else:          self.right = BinaryTree(val)

    def inorder(self) -> Iterator[int]:
        if self.left:  yield from self.left.inorder()
        yield self.value
        if self.right: yield from self.right.inorder()

tree = BinaryTree(5)
for n in [3, 7, 1, 4, 6, 8]:
    tree.insert(n)
print(list(tree.inorder()))  # [1, 3, 4, 5, 6, 7, 8]
```

== SQL
```sql
WITH monthly AS (
    SELECT DATE_TRUNC('month', created_at) AS month,
           SUM(amount)                     AS revenue,
           COUNT(DISTINCT user_id)         AS customers
    FROM orders WHERE status = 'completed'
    GROUP BY 1
),
ranked AS (
    SELECT *, ROUND(100.0 *
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / NULLIF(LAG(revenue) OVER (ORDER BY month), 0), 2) AS pct_change
    FROM monthly
)
SELECT month, revenue, customers, pct_change
FROM ranked ORDER BY month DESC LIMIT 12;
```

== TypeScript
```typescript
type Result<T, E = Error> =
  | { ok: true;  value: T }
  | { ok: false; error: E };

class EventEmitter<Events extends Record<string, unknown>> {
  private listeners = new Map<keyof Events, Set<Function>>();

  on<K extends keyof Events>(event: K, cb: (data: Events[K]) => void): this {
    if (!this.listeners.has(event)) this.listeners.set(event, new Set());
    this.listeners.get(event)!.add(cb);
    return this;
  }

  emit<K extends keyof Events>(event: K, data: Events[K]): void {
    this.listeners.get(event)?.forEach(fn => fn(data));
  }
}
```

== Bash
```bash
#!/usr/bin/env bash
set -euo pipefail

DEPLOY_DIR="/var/www/app"
BACKUP_DIR="/var/www/backups/$(date +%Y%m%d_%H%M%S)"
log() { echo "[$(date +%H:%M:%S)] $*"; }

log "Starting deployment..."
mkdir -p "$BACKUP_DIR"
rsync -a --delete "$DEPLOY_DIR/" "$BACKUP_DIR/"

if git -C "$DEPLOY_DIR" pull origin main; then
    log "Success. Reloading nginx..."
    systemctl reload nginx
else
    log "Failed — rolling back..."
    rsync -a --delete "$BACKUP_DIR/" "$DEPLOY_DIR/"
    exit 1
fi
```

= Scripting & Automation

== Functions & Higher-Order Functions

#let square(x)   = x * x
#let double(x)   = x * 2
#let compose(f, g) = x => f(g(x))
#let apply-n(f, x, n) = if n == 0 { x } else { apply-n(f, f(x), n - 1) }

#table(columns: (auto, 1fr), stroke: 0.5pt + luma(200), inset: (x: 0.8em, y: 0.5em),
  fill: (c, r) => if r == 0 { luma(240) } else { none },
  [*Expression*],                     [*Result*],
  [`square(9)`],                      [#square(9)],
  [`double(13)`],                     [#double(13)],
  [`compose(square, double)(4)`],     [#compose(square, double)(4)],
  [`apply-n(double, 1, 8)`],          [#apply-n(double, 1, 8)],
)

== Array Operations

#let nums = (3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5)
#table(columns: (auto, 1fr), stroke: 0.5pt + luma(200), inset: (x: 0.8em, y: 0.5em),
  fill: (c, r) => if r == 0 { luma(240) } else { none },
  [*Operation*],           [*Result*],
  [Original],              [#nums.map(str).join(", ")],
  [`map(x => x * 2)`],    [#nums.map(x => x * 2).map(str).join(", ")],
  [`filter(x => x > 4)`], [#nums.filter(x => x > 4).map(str).join(", ")],
  [`sum()`],               [#nums.sum()],
  [`min() / max()`],       [#calc.min(..nums) / #calc.max(..nums)],
  [`sorted()`],            [#nums.sorted().map(str).join(", ")],
  [`sorted().rev()`],      [#nums.sorted().rev().map(str).join(", ")],
  [`slice(2, 6)`],         [#nums.slice(2, 6).map(str).join(", ")],
  [`len()`],               [#nums.len()],
)

*Zip + enumerate with colored badges:*
#let letters = ("a","b","c","d","e")
#let values  = (10, 20, 30, 40, 50)
#for (i, pair) in letters.zip(values).enumerate() [
  #badge([#(i+1). #pair.first() = #pair.last()], color: color.mix((eastern, 100% - i * 20%), (purple, i * 20%)))
  #h(4pt)
]

== String Operations

#let s = "The quick brown fox jumps over the lazy dog"
#table(columns: (auto, 1fr), stroke: 0.5pt + luma(200), inset: (x: 0.8em, y: 0.5em),
  fill: (c, r) => if r == 0 { luma(240) } else { none },
  [*Operation*],              [*Result*],
  [`len()`],                  [#s.len()],
  [`contains("fox")`],        [#repr(s.contains("fox"))],
  [`replace("fox","cat")`],   [#s.replace("fox","cat")],
  [`split(" ").len()`],       [#s.split(" ").len() words],
  [`slice(4, 9)`],            [#s.slice(4, 9)],
  [`starts-with("The")`],     [#repr(s.starts-with("The"))],
  [`ends-with("dog")`],       [#repr(s.ends-with("dog"))],
  [`upper()`],                [#upper(s)],
  [`"  hi  ".trim()`],        [#"  hi  ".trim()],
)

== FizzBuzz via Loop

#{
  let fizzbuzz(n) = if calc.rem(n, 15) == 0 { ("FizzBuzz", purple) }
    else if calc.rem(n, 3) == 0 { ("Fizz", blue) }
    else if calc.rem(n, 5) == 0 { ("Buzz", green) }
    else { (str(n), luma(70)) }

  grid(columns: 10, gutter: 5pt,
    ..range(1, 31).map(n => {
      let (label, color) = fizzbuzz(n)
      align(center, badge(label, color: color))
    })
  )
}

== Fibonacci (Iterative)

#{
  // Build the sequence iteratively
  let fib-seq = {
    let (a, b) = (0, 1)
    let result = ()
    while result.len() < 22 {
      result += (a,)
      let c = a + b
      a = b
      b = c
    }
    result
  }

  // Render as two rows of 6: header + values, header + values
  let half = calc.ceil(fib-seq.len() / 2)
  align(center)[
    #table(
      columns: half,
      align: center,
      fill: (c, r) => if calc.even(r) { eastern.lighten(50%) } else { luma(248) },
      stroke: 0.5pt + luma(200), inset: (x: 0.7em, y: 0.5em),
      ..fib-seq.slice(0, half).enumerate().map(pair => text(fill: white, weight: "bold")[n=#pair.first()]),
      ..fib-seq.slice(0, half).map(v => [#v]),
      ..fib-seq.slice(half).enumerate().map(pair => text(fill: white, weight: "bold")[n=#(pair.first() + half)]),
      ..fib-seq.slice(half).map(v => [#v]),
    )
  ]
}

== Datetime

Today: *#datetime.today().display("[weekday repr:long], [month repr:long] [day], [year]")*

#let milestones = (
  (datetime(year: 2022, month: 12, day: 6),  "Typst publicly announced"),
  (datetime(year: 2023, month: 3,  day: 21), "Typst open beta launched"),
  (datetime(year: 2023, month: 10, day: 16), "Typst v0.9 released"),
  (datetime(year: 2024, month: 3,  day: 15), "Typst v0.11 released"),
  (datetime(year: 2025, month: 1,  day: 1),  "Typst continues growing"),
)
#table(columns: (auto, 1fr), stroke: 0.5pt + luma(200), inset: (x: 0.8em, y: 0.5em),
  fill: (c, r) => if r == 0 { eastern.lighten(50%) } else if calc.odd(r) { luma(248) } else { white },
  table.header(
    text(fill: white, weight: "bold")[Date],
    text(fill: white, weight: "bold")[Milestone],
  ),
  ..milestones.map(m => (
    [#m.first().display("[year]-[month]-[day]")], [#m.last()],
  )).flatten()
)

= Fonts & Typography

== OpenType Features

#block(stroke: 0.5pt + gray, inset: 1em, radius: 4pt)[
  #table(columns: (auto, 1fr), stroke: none, inset: (x: 0.5em, y: 0.4em),
    [*Ligatures on:*],       [#text(ligatures: true)[fi fl ff ffi ffl ft ct]],
    [*Ligatures off:*],      [#text(ligatures: false)[fi fl ff ffi ffl ft ct]],
    [*Small caps:*],         [#smallcaps[OpenType Small Caps]],
    [*Tracking +0.2em:*],    [#text(tracking: 0.2em)[W I D E  S P A C I N G]],
    [*Tracking -0.05em:*],   [#text(tracking: -0.05em)[Tighter kerning feels denser]],
    [*Lining numbers:*],     [#text(number-type: "lining")[0123456789 — \$1,234.56]],
    [*Old-style numbers:*],  [#text(number-type: "old-style")[0123456789 — \$1,234.56]],
    [*Fractions:*],          [#text(fractions: true)[1/2 + 1/3 = 5/6]],
  )
]

== Text Decorations

#table(columns: (auto, 1fr), stroke: 0.5pt + luma(200), inset: (x: 0.8em, y: 0.5em),
  [Underline default],            [#underline[Standard underline]],
  [Underline thick red],          [#underline(stroke: 2pt + red, offset: 3pt)[Thick red underline]],
  [Underline dashed blue],        [#underline(stroke: (paint: blue, thickness: 1.5pt, dash: "dashed"), offset: 3pt)[Dashed blue]],
  [Overline teal],                [#overline(stroke: 1.5pt + eastern)[Overline]],
  [Strikethrough default],        [#strike[Default strike]],
  [Strikethrough red],            [#strike(stroke: 2pt + red)[Red strikethrough]],
  [Highlight yellow],             [#highlight(fill: yellow)[Yellow]],
  [Highlight gradient],           [#highlight(fill: gradient.linear(yellow, orange))[Gradient highlight]],
)

= Data Loading & Visualization

== CSV from External File

#let csv-data = csv("data.csv")
#align(center)[
  #table(
    columns: csv-data.first().len(),
    fill: (c, r) => if r == 0 { eastern.lighten(40%) } else if calc.odd(r) { luma(248) } else { white },
    stroke: 0.5pt + luma(200), inset: (x: 0.8em, y: 0.5em),
    ..csv-data.first().map(h => text(fill: white, weight: "bold")[#h]),
    ..csv-data.slice(1).flatten()
  )
]

== Bar Chart (Native Drawing)

#let bar-data = (("2020",1000,200),("2021",1500,350),("2022",2200,500),("2023",3000,800))
#let max-val = 3200
#let ch = 110pt
#let bw = 30pt
#let gap = 30pt
#let x0 = 44pt

#align(center)[
  #box(height: ch + 50pt, width: 330pt)[
    #for (i, v) in (0, 1000, 2000, 3000).enumerate() {
      let y = ch * (1 - v / max-val)
      place(top + left, dx: 0pt, dy: y)[
        #text(size: 7pt, fill: luma(100))[#v] #h(2pt)
        #line(length: 283pt, stroke: 0.4pt + luma(215))
      ]
    }
    #for (i, item) in bar-data.enumerate() {
      let (lbl, rev, prof) = (item.at(0), item.at(1), item.at(2))
      let x  = x0 + i * (2 * bw + gap)
      let rh = ch * rev  / max-val
      let ph = ch * prof / max-val
      place(top + left, dx: x,         dy: ch - rh)[
        #rect(width: bw, height: rh, radius: (top-left: 3pt, top-right: 3pt),
          fill: gradient.linear(eastern.lighten(20%), eastern, dir: ttb))
      ]
      place(top + left, dx: x + bw + 3pt, dy: ch - ph)[
        #rect(width: bw, height: ph, radius: (top-left: 3pt, top-right: 3pt),
          fill: gradient.linear(green.lighten(30%), green.darken(10%), dir: ttb))
      ]
      place(top + left, dx: x + 2pt,       dy: ch - rh - 11pt)[#text(size: 7pt, weight: "bold", fill: eastern.darken(20%))[#rev]]
      place(top + left, dx: x + 8pt,       dy: ch + 5pt)[#text(size: 8pt)[#lbl]]
    }
    #place(top + left, dx: x0 - 3pt, dy: 0pt)[#line(length: ch, angle: 90deg, stroke: 1.5pt + luma(80))]
    #place(top + left, dx: x0 - 3pt, dy: ch)[#line(length: 283pt, stroke: 1.5pt + luma(80))]
    #place(bottom + right, dy: -5pt)[
      #text(size: 8pt)[
        #box(fill: eastern, width: 8pt, height: 8pt, radius: 2pt) Revenue #h(0.5em)
        #box(fill: green,   width: 8pt, height: 8pt, radius: 2pt) Profit
      ]
    ]
  ]
]

= Cross-References, Labels & Figures

*Poisson equation:*
$ nabla^2 phi = -rho / epsilon_0 $ <poisson>

*Time-independent Schrödinger equation:*
$ hat(H) Psi = E Psi, quad hat(H) = -planck^2/(2m) nabla^2 + V(bold(r)) $ <schrodinger>

*Maxwell's equations (differential form):*
$ nabla dot.op bold(E) = rho/epsilon_0 $ 
$ nabla times bold(B) = mu_0 bold(J) + mu_0 epsilon_0 (partial bold(E))/(partial t) $ <maxwell>

Equations @poisson, @schrodinger, and @maxwell are three of the most important PDEs in physics.
Typst generates these links automatically — just label with `<tag>` and reference with `@tag`.

#figure(
  grid(columns: 3, gutter: 1em,
    rect(width: 100%, height: 50pt, radius: 5pt, fill: gradient.linear(red, orange, yellow)),
    rect(width: 100%, height: 50pt, radius: 5pt, fill: gradient.radial(white, eastern)),
    rect(width: 100%, height: 50pt, radius: 5pt, fill: gradient.conic(blue, purple, red, blue)),
  ),
  caption: [Three gradient types: linear, radial, conic.],
) <gradients>

As shown in @gradients, all three gradient types are built-in with no external packages.

#figure(
  table(columns: 3, stroke: 0.5pt + gray, inset: 0.5em,
    [*A*],[*B*],[*A XOR B*],
    [0],[0],[0],[0],[1],[1],[1],[0],[1],[1],[1],[0],
  ),
  caption: [`#figure` wraps any content — tables, drawings, or code.],
  kind: table,
) <xor-table>

@xor-table shows that figures can wrap any content type, not just images.

= State, Counters & Context

#callout(title: "Live document position", color: eastern)[
  - Current page: #context counter(page).display()
  - Total pages: #context counter(page).final().first()
  - Heading counter: #context counter(heading).display("1.1.1")
]

*Auto-numbered examples (custom counter):*

#example[The derivative of $x^n$ is $n x^(n-1)$ (Power Rule).]
#example[The integral of $x^n$ is $x^(n+1)\/(n+1)+C$ for $n != -1$ (Reverse Power Rule).]
#example[By L'Hôpital's rule, $lim_(x->0) sin(x)/x = 1$.]

*Mutable state (running cart total):*

#{
  let cart-items = (
    ("Coffee beans",       14),
    ("Notebook",            8),
    ("Mechanical pencil",  12),
    ("USB hub",            29),
    ("Desk lamp",          45),
  )
  let running = 0
  let rows = ()
  for item in cart-items {
    running += item.last()
    rows += (
      [#item.first()],
      table.cell(align: right)[\$#item.last()],
      table.cell(align: right, fill: eastern.lighten(90%))[\$#running],
    )
  }
  align(center)[
    #table(
      columns: (1fr, auto, auto),
      fill: (c, r) => if r == 0 { eastern.lighten(50%) } else { none },
      stroke: 0.5pt + luma(200), inset: (x: 0.8em, y: 0.5em),
      table.header(
        text(fill: white, weight: "bold")[Item],
        text(fill: white, weight: "bold")[Price],
        text(fill: white, weight: "bold")[Running Total],
      ),
      ..rows,
      table.cell(fill: luma(235))[],
      table.cell(fill: luma(235), align: right)[*Grand Total:*],
      table.cell(fill: luma(235), align: right)[*\$#running*],
    )
  ]
}

= Footnotes

Footnotes are trivially placed inline.#footnote[Footnote one — automatically collected and placed at the bottom of the page.] You can add as many as you like.#footnote[Footnote two — multiple footnotes on the same page are numbered sequentially.] Typst handles all numbering, spacing, and page-reflow automatically.#footnote[Footnote three — if a footnote doesn't fit on the current page, Typst intelligently splits the body text to make room.]

#callout(title: "Tip", color: green)[
  You can also create custom styled side-notes by defining your own `#let` components — like this `callout` box — to replace margin notes with consistently styled inline callouts.
]

= Bibliography & Citations

Typst natively supports `.bib` (BibTeX) and `.yml` bibliography files. Cite with `@key` syntax:
@typst2023 introduced a new era of typesetting, building on ideas described by @knuth1984.

#bibliography("refs.bib")