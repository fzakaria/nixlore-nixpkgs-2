From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"docutils:_0.19_=E2=86=92_0.20.1"?=
Date: Wed, 16 Aug 2023 08:44:16 +0000
Message-ID: <249446.c1680205275@nixpkgs.nixlore.dev>
In-Reply-To: <249446@nixpkgs.nixlore.dev>
References: <249446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249446#issuecomment-1680205275
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/tree/1daf1298306546c39b3ed0e336a63a02339d4d0a/pkgs/development/ocaml-modules/mtime

mtime is one of those packages I had to deal with recently when getting an OCaml library merged. mtime stays at latest stable. Legacy applications & libraries using an old, unsupported version now use a pinned old version @ mtime_1. According to this (https://github.com/NixOS/nixpkgs/blob/caac0eb6bdcad0b32cb2522e03e4002c8975c62e/doc/languages-frameworks/ocaml.section.md?plain=1#L29), libraries as buildInputs get added to the `OCAMLPATH` env var.

With applications they are used as a separate buildInput
https://github.com/NixOS/nixpkgs/blob/1daf1298306546c39b3ed0e336a63a02339d4d0a/pkgs/applications/science/logic/acgtk/default.nix#L21

With libraries, it’s overridden on callPackage https://github.com/NixOS/nixpkgs/blob/1daf1298306546c39b3ed0e336a63a02339d4d0a/pkgs/top-level/ocaml-packages.nix#L57
