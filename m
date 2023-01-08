From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell into default.nix: 'with import <nixpkgs> {};' ignored, but the same given on cmdline worked
Date: Sun, 08 Jan 2023 06:59:24 +0000
Message-ID: <172061.c1374732931@nixpkgs.nixlore.dev>
In-Reply-To: <172061@nixpkgs.nixlore.dev>
References: <172061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172061#issuecomment-1374732931
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are not doing the same. Notice the `callPackage` in the command-line version (omitting the `nix-shell -E` for simplicity):
>
> ```nix
> with import <nixpkgs> {}; callPackage ./default.nix {}
> ```
>
> What `callPackage` does is that it passes packages from the scope it belongs to as arguments to the function given to it as the first argument (or, if the argument is file path, to the [function obtained by importing the path](https://github.com/NixOS/nixpkgs/blob/fc1b9fa25f5c5c50d0402b6c29be6293c8352167/lib/customisation.nix#L119)).
>
> Avoiding the `with` statement to make it clear where do things come from, you have the following:
>
> ```nix
> let
>   pkgs = import <nixpkgs> {};
> in
> pkgs.callPackage ./default.nix {}
> ```
>
> which is the same as:
>
> ```nix
> let
>   pkgs = import <nixpkgs> {};
> in
> pkgs.callPackage (import ./default.nix) {}
> ```
>
> which further expands to:
>
> ```nix
> let
>   pkgs = import <nixpkgs> {};
> in
> pkgs.callPackage
>   (
>     with import <nixpkgs> {};
>     { lib, stdenv, fetchFromGitHub, pkg-config, xorg }:
> 
>     /* ... */
>   )
>   {}
> ```
>
> Assuming every used variable is available as one of the arguments, the `with` statement is useless here, since anything brought into the scope by it will be shadowed – remember Nix is a programming language and you generally cannot use “variables” that are not in scope.
>
> ```nix
> let
>   pkgs = import <nixpkgs> {};
> in
> pkgs.callPackage
>   (
>     { lib, stdenv, fetchFromGitHub, pkg-config, xorg }:
> 
>     /* ... */
>   )
>   {}
> ```
>
> Now we can see substitute out `callPackage`:
>
> ```nix
> let
>   pkgs = import <nixpkgs> {};
> in
> (
>   { lib, stdenv, fetchFromGitHub, pkg-config, xorg }:
> 
>   /* ... */
> )
>   (
>     {
>       lib = pkgs.lib;
>       stdenv = pkgs.stdenv;
>       fetchFromGitHub = pkgs.fetchFromGitHub;
>       pkg-config = pkgs.pkg-config;
>       xorg = pkgs.xorg;
>     }
>     // {} # This is the second argument of `callPackage`
>   )
> ```
>
> Whereas, if you just call `nix-shell` without arguments, it will be essentially the same as `nix-shell -E 'import ./shell.nix'` or `nix-shell -E 'import ./default.nix'` (if `shell.nix` does not exist).
>
> Resolving
>
> ```nix
> import ./default.nix
> ```
>
> you get
>
> ```nix
> with import <nixpkgs> {};
> 
> { lib, stdenv, fetchFromGitHub, pkg-config, xorg }:
> 
> /* ... */
> ```
>
> The `with` statement will make the packages from Nixpkgs available in the scope and return the inner expression. And since the inner expression is a function, `nix-shell` will try to call it. But you did not pass it any value, nor do the function arguments have default values so the call will fail:
>
> ```
> error: cannot evaluate a function that has an argument without a value ('lib')
> 
>        Nix attempted to evaluate a function as a top level expression; in
>        this case it must have its arguments supplied either by default
>        values, or passed explicitly with '--arg' or '--argstr'. See
>        https://nixos.org/manual/nix/stable/expressions/language-constructs.html#functions.
> 
>        at /home/jtojnar/Projects/nixpkgs/shell.nix:3:3:
> 
>             2|
>             3| { lib, stdenv, fetchFromGitHub, pkg-config, xorg }:
>              |   ^
>             4|
> ```
@jtojnar -- if you're back to coming back to this -- I would expect the following to work in light of your comment, but I get a different error:
```
 % nix-shell -p '
let
  pkgs = import <nixpkgs> {};
in
pkgs.callPackage ./default.nix {}
'
error: Function called without required argument "findlib" at /Users/ahillman/Development/nixpkgs/pkgs/development/ocaml-modules/expat/default.nix:1, did you mean "indilib"?
(use '--show-trace' to show detailed location information)
```
