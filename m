From: "teu5us" <teu5us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reusing quicklisp-to-nix
Date: Thu, 16 Dec 2021 09:52:29 +0000
Message-ID: <150941.c995611186@nixpkgs.nixlore.dev>
In-Reply-To: <150941@nixpkgs.nixlore.dev>
References: <150941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150941#issuecomment-995611186
X-GitHub-Login: teu5us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell I'm using:
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

let
  buildLispPackage = lispPackages.buildLispPackage;
  qlPkgsFor = clwrapper: callPackage ./nix-lisp/quicklisp-to-nix.nix {
    inherit clwrapper buildLispPackage;
  };
  localQlPkgs = dontRecurseIntoAttrs (qlPkgsFor (wrapLisp sbcl));
  qlPkgs = localQlPkgs // quicklispPackagesSBCL;
  lp = recurseIntoAttrs (qlPkgs // (lispPackagesFor (wrapLisp sbcl)));
in
mkShell {
  buildInputs = [
    sbcl lp.clwrapper lp.hunchentoot lp.djula lp.cl-pass
  ];
}
```
Modified part of the generator shell:
```
{ pkgs ? import <nixpkgs> {} }:
with import (pkgs.path + "/default.nix") {};
let
openssl_lib_marked = import (pkgs.path + "/pkgs/development/lisp-modules/openssl-lib-marked.nix");
...
```
Here I use packages that exist in the `pkgs.lispPackages` set. They are checked by `quicklisp-to-nix` and expressions are created, but `nix` uses the old ones from the tree.

`quicklisp-to-nix`, when used locally, should check if a requested package already exists in `pkgs/development/lisp-modules/quicklisp-to-nix-systems.txt`.
