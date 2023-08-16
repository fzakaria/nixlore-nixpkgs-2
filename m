From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to customize manim's LaTeX package
Date: Wed, 16 Aug 2023 16:00:46 +0000
Message-ID: <249566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249566
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I find no easy way to customize the LaTeX package used by manim. As a result, I cannot use packages like mathtools since only very few packages are included by default:

https://github.com/NixOS/nixpkgs/blob/62730f2c3107f2f9e4684f05236ea9dc8066568d/pkgs/applications/video/manim/default.nix#L126-L131

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p manim`
2. Create a file `test.py` containing:
```
from manim import *

template = TexTemplate(preamble=r'\usepackage{mathtools}')

class Intro(Scene):
    def construct(self):

        termsTitle = Tex(r"a \coloneqq b", tex_template=template)
        self.play(FadeIn(termsTitle.to_edge(UP)))
        self.wait()
```
3. Run `manim -pql test.py Intro` and observe "LaTeX Error: File `mathtools.sty' not found.".

### Expected behavior

I would like to be able to use my custom LaTeX distribution, like `texlive.combined.scheme-full`.

### Notify maintainers

@friedelino

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249566
