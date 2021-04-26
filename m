From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dtoa: disable hardening feature based on more accurate condition
Date: Mon, 26 Apr 2021 17:42:50 +0000
Message-ID: <120714.c827026161@nixpkgs.nixlore.dev>
In-Reply-To: <120714@nixpkgs.nixlore.dev>
References: <120714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120714#issuecomment-827026161
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How were you able to trigger this outside of darwin?

I've tried to check the failure like so, but it seems to be expecting gcc either way, something we should fix as well probably:
```
$ nix-build -E 'with import <nixpkgs> {}; ocamlPackages.dtoa.override { stdenv = clangStdenv; buildDunePackage = ocamlPackages.buildDunePackage.override { stdenv = clangStdenv; }; }'
these derivations will be built:
  /nix/store/m71j6247239b891a8rn6mwdpa9cq1ip0-ocaml4.10.2-dtoa-0.3.2.drv
building '/nix/store/m71j6247239b891a8rn6mwdpa9cq1ip0-ocaml4.10.2-dtoa-0.3.2.drv'...
unpacking sources
unpacking source archive /nix/store/18k1yw6sg09f2nvkqmr8sh2mx0ag8zfm-dtoa-v0.3.2.tbz
source root is dtoa-v0.3.2
setting SOURCE_DATE_EPOCH to timestamp 1560728223 of file dtoa-v0.3.2/test/test.ml
patching sources
configuring
no configure script, doing nothing
building
Error: Program gcc not found in the tree or in PATH
 (context: default)

builder for '/nix/store/m71j6247239b891a8rn6mwdpa9cq1ip0-ocaml4.10.2-dtoa-0.3.2.drv' failed with exit code 1
error: build of '/nix/store/m71j6247239b891a8rn6mwdpa9cq1ip0-ocaml4.10.2-dtoa-0.3.2.drv' failed
```
