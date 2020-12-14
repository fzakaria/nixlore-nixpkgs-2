From: "joprice" <joprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ppx_deriving incompatible with dune 2
Date: Mon, 14 Dec 2020 15:41:50 +0000
Message-ID: <106907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106907
X-GitHub-Login: joprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When using ppx_deriving with dune 2, builds fail with errors like `Error: Ppx dependency on a non-ppx library "ppx_deriving.std"`. This is due to a missing line in the META file of ppx_deriving, `library_kind = "ppx_deriver"`, which is only generated if the package is built with dune 2. This is similar to an issue identified outside the scope of nix https://github.com/ocaml/dune/issues/3057#issuecomment-744044831.

**To Reproduce**
Steps to reproduce the behavior:
1. Clone https://github.com/joprice/ocaml-scratch
2. Run `nix-shell --run "dune build bin/main.exe"`
3. Witness an error as below

```
File "lib/dune", line 4, characters 19-35:
4 |   (preprocess (pps ppx_deriving.std ppx_sexp_conv))
                       ^^^^^^^^^^^^^^^^
Error: Ppx dependency on a non-ppx library "ppx_deriving.std". If
"ppx_deriving.std" is in fact a ppx rewriter library, it should have (kind
ppx_rewriter) in its dune file.
Done: 0/0 (jobs: 0)%
```

**Expected behavior**
The build should complete without errors

**Notify maintainers**
@maurer 

**Metadata**

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.9`
 - channels(josephprice): `"home-manager, nixpkgs-21.03pre257989.f1f9a55fb4b"`
 - nixpkgs: `/Users/josephprice/.nix-defexpr/channels/nixpkgs
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106907
