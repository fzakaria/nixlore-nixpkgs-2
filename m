From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages: update to Quicklisp 2022-02-20
Date: Mon, 06 Jun 2022 12:34:22 +0000
Message-ID: <176413.c1147398543@nixpkgs.nixlore.dev>
In-Reply-To: <176413@nixpkgs.nixlore.dev>
References: <176413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176413#issuecomment-1147398543
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to build `lispPackages`:

```
[luke@snowy:~/git/nixpkgs-lisp]$ nix-build --show-trace . -A lispPackages
error: infinite recursion encountered

       at /home/luke/git/nixpkgs-lisp/pkgs/stdenv/generic/make-derivation.nix:329:7:

          328|       depsHostHostPropagated      = lib.elemAt (lib.elemAt propagatedDependencies 1) 0;
          329|       propagatedBuildInputs       = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
             |       ^
          330|       depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'lisp-mgl-pax-20220220-git'

       at /home/luke/git/nixpkgs-lisp/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'lisp-try-20220220-git'

       at /home/luke/git/nixpkgs-lisp/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'lisp-named-readtables-20220220-git'

       at /home/luke/git/nixpkgs-lisp/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'lisp-cl-interpol-20201220-git'

       at /home/luke/git/nixpkgs-lisp/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'lisp-access-20210124-git'

       at /home/luke/git/nixpkgs-lisp/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let
```
I have no idea what this is about though :-\
