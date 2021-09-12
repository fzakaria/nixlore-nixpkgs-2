From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_kernelshark:_1.2_=E2=86=92_2.0.1_(and_related_u?= =?utf-8?q?pdates:_trace-cmd,_...)?=
Date: Sun, 12 Sep 2021 23:52:33 +0000
Message-ID: <137584.c917735996@nixpkgs.nixlore.dev>
In-Reply-To: <137584@nixpkgs.nixlore.dev>
References: <137584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137584#issuecomment-917735996
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137584` at 8474d57d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- kernelshark
- libtraceevent
- libtracefs
- trace-cmd

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/os-specific/linux/libtraceevent/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 137584` at eee1a4f5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- kernelshark
- libtraceevent
- libtracefs
- trace-cmd

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/trace-cmd/default.nix:50:5:
```
   |
50 |     license     = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `docbook_xsl`.
Near pkgs/os-specific/linux/trace-cmd/kernelshark.nix:2:3:
```
  |
2 | , docbook_xsl, json_c, mesa_glu, freeglut, trace-cmd, pkg-config
  |   ^
```
- warning: unused-argument

Unused argument: `asciidoc`.
Near pkgs/os-specific/linux/trace-cmd/kernelshark.nix:1:47:
```
  |
1 | { lib, mkDerivation, fetchgit, qtbase, cmake, asciidoc
  |                                               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/trace-cmd/kernelshark.nix:32:5:
```
   |
32 |     license     = licenses.gpl2;
   |     ^
```
