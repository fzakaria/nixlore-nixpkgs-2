From: "boblehest" <boblehest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: manim-slides
Date: Sat, 26 Apr 2025 10:43:05 +0000
Message-ID: <251914.c2832027075@nixpkgs.nixlore.dev>
In-Reply-To: <251914@nixpkgs.nixlore.dev>
References: <251914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251914#issuecomment-2832027075
X-GitHub-Login: boblehest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be broken:
>
> ```
>   File "/nix/store/j4kd5kqgdpccjlqqbz52cmzvpd99xi6s-python3.12-manim-slides-5.1.9/lib/python3.12/site-packages/manim_slides/present/__init__.py", line 292, in present
>     from .player import Player
>   File "/nix/store/j4kd5kqgdpccjlqqbz52cmzvpd99xi6s-python3.12-manim-slides-5.1.9/lib/python3.12/site-packages/manim_slides/present/player.py", line 8, in <module>
>     from qtpy.QtMultimediaWidgets import QVideoWidget
>   File "/nix/store/vm4yqw3hfz503kz8n29dz56zci0pirph-python3.12-qtpy-2.4.1/lib/python3.12/site-packages/qtpy/QtMultimediaWidgets.py", line 15, in <module>
>     from PyQt6.QtMultimediaWidgets import *
> ModuleNotFoundError: No module named 'PyQt6.QtMultimediaWidgets'
> ```
>
> Adding `python3Packages.pyside6` fixes it, but currently results in a segmentation fault.

I managed to make it work by overriding the pyqt6 package. As I understand it, PyQt6 looks at its environment during build time to determine which Qt modules to expose as Python modules -- just another example of Python libraries doing silly ad-hoc dependency management causing issues down the line. The fix is to add the desired Qt6 modules as buildInputs for pyqt6. Maybe it can work with a smaller set of Qt modules, but I didn't manage to find anything smaller than `qt6.full` which worked.

Here's the flake I'm using:
```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs { inherit system; };

      myPython = pkgs.python3.override {
        packageOverrides = self: super: {
          pyqt6 = super.pyqt6.overridePythonAttrs (old: {
            buildInputs = (old.buildInputs or []) ++ [
              super.qt6.full
            ];
          });
        };
      };
    in {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          (myPython.withPackages (p: [ p.manim p.manim-slides p.pyqt6 ]))
          pkgs.qt6.full
        ];
      };
    };
}
```
