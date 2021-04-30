From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: 2.0.1 -> 2.0.2
Date: Fri, 30 Apr 2021 12:09:51 +0000
Message-ID: <121260.c830049869@nixpkgs.nixlore.dev>
In-Reply-To: <121260@nixpkgs.nixlore.dev>
References: <121260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121260#issuecomment-830049869
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121260` at 9d38355a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cutter
- rizin

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/rizin/cutter.nix:41:5:
```
   |
41 |     license = licenses.gpl3;
   |     ^
```
- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/tools/analysis/rizin/default.nix:44:3:
```
   |
44 |   nativeBuildInputs = [ pkg-config meson ninja cmake (python3.withPackages (ps: [ ps.setuptools ])) ];
   |   ^
```
