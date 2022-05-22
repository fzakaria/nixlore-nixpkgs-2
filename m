From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 13:55:20 +0000
Message-ID: <173909.rc878865834@nixpkgs.nixlore.dev>
In-Reply-To: <173909.rc878863090@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev> <173909.rc878863090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#discussion_r878865834
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/bison/default.nix b/pkgs/development/tools/parsing/bison/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>    # Otherwise tests fail due to incorrect unicode symbol oconversion.
>    configurePlatforms = [ "build" "host" ];
>  
> +  # there's a /bin/sh shebang in bin/yacc which when no strictDeps is patched with the build stdenv shell
> +  # however when cross-compiling it would still be patched with the build stdenv shell which would be wrong
> +  # cannot add bash to buildInputs due to infinite recursion
> +  strictDeps = stdenv.hostPlatform != stdenv.buildPlatform;

```
nix-repl> stdenv.shell
"/nix/store/wpcyy8zajlr47y0vmljwj3ppgck0rb7k-bash-5.1-p16/bin/bash"

nix-repl> stdenv.shellPackage
«derivation /nix/store/5qnnrqd025j0swnvhiqxg7sda2x9n9yl-bash-5.1-p16.drv»
```

changing it to `stdenv.shellPackage` gives

```
$ nix build ".#bison"
error: attribute 'shellPackage' missing

       at /nix/store/czfggskqip31vji4mwgpvgp0474j79yl-source/pkgs/development/tools/parsing/bison/default.nix:27:68:

           26|     # causing infinite recursion during bootstrapping
           27|     (if stdenv.hostPlatform != stdenv.buildPlatform then bash else stdenv.shellPackage)
             |                                                                    ^
           28|   ];
(use '--show-trace' to show detailed location information)
```
