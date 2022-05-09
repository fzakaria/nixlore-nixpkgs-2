From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell into default.nix: 'with import <nixpkgs> {};' ignored, but the same given on cmdline worked
Date: Mon, 09 May 2022 14:46:02 +0000
Message-ID: <172061.c1121199962@nixpkgs.nixlore.dev>
In-Reply-To: <172061@nixpkgs.nixlore.dev>
References: <172061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172061#issuecomment-1121199962
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's impossible to run my default.nix without callPackage ?!

If you have a function, you must pass arguments it needs, just like in any other programming language. `callPackage`-based dependency injection is the best way for this but you can also pass the arguments manually as demonstrated in the “Now we can see substitute out `callPackage`” example above.

> When I try to use callPackage inside the file, I get:
>
> ```shell
> error: syntax error, unexpected ',', expecting '.' or '='
> ```
That is because you are missing parentheses around the function you want to pass as the first argument of `callPackage` (should also be camelCase BTW). Nix parser cannot really know where the function body should end¹, so it requires parentheses around functions used in certain places².

------

> By the way, my default.nix is the one in nixpkgs from spectrwm, with-statement added on top of it. And, I know I build it from source nix-shelling into the project, asaid default.nix. I can show the executable with nix-store-paths in it ...

The store paths will be identical when the produced derivation is the same. It does not really matter how you pass around variables, as long as the same arguments are passed to `mkDerivation`.

> The thing is: I'm pretty sure, the other day my default.nix was working without trouble VS. you basically saying it's impossible to run my default.nix without callPackage ?!

Well, if you have the function, you must pass it the arguments. But function arguments are not the only way to set “variables”. You can remove/comment out the function head and define the “variables” explicitly:
```nix
let
  pkgs = import <nixpkgs> {};
  lib = pkgs.lib;
  stdenv = pkgs.stdenv;
  fetchFromGitHub = pkgs.fetchFromGitHub;
  pkg-config = pkgs.pkg-config;
  xorg = pkgs.xorg;
in
# { lib, stdenv, fetchFromGitHub, pkg-config, xorg }:

/* ... */
```
Or you can introduce them implicitly using the `with` statement.

------

1. Consider simpler example `f a: g a b`,  should `b` be an argument of `f` (parsed as `f (a: g a) b`) or `g` (parsed as `f (a: g a b)`)?
2. Basically, any place where it would be ambiguous (e.g. function arguments). And for most expression types – really, the only expressions that do not require parentheses when passed as arguments are the single simple ones (various literals like numbers or strings, “variable” names, attribute reference `foo.bar`) and attribute sets… So when it  sees `{` after `callPackage` the only allowed AST node corresponding to a code starting with `{` will be an attribute set.
