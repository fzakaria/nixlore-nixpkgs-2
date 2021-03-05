From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fst: init at 0.4.5
Date: Fri, 05 Mar 2021 23:22:39 +0000
Message-ID: <115214.c791785200@nixpkgs.nixlore.dev>
In-Reply-To: <115214@nixpkgs.nixlore.dev>
References: <115214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115214#issuecomment-791785200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115214` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- fst: plain log <https://termbin.com/nsmv>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/7a8f33bf487f495f69c67d6f3292700c/raw/index.html>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fst:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/text/fst/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
darwin patch which needs stdenv as an input.
I thought I could get away with a simple suggestion and squash. :D
```diff
diff --git a/pkgs/tools/text/fst/default.nix b/pkgs/tools/text/fst/default.nix
index 1d2dfd3ecd1..738fd69dc64 100644
--- a/pkgs/tools/text/fst/default.nix
+++ b/pkgs/tools/text/fst/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , rustPlatform
+, libiconv
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,6 +24,8 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [ "--workspace" ];
   cargoSha256 = "0svn2gzipslz939396rcydqx3i1x07l7acas7fhql12n59n2yrxw";
 
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
+
   doInstallCheck = true;
   installCheckPhase = ''
     csv="$(mktemp)"
```
