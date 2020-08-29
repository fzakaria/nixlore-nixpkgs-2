From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sat, 29 Aug 2020 15:18:29 +0000
Message-ID: <94637.rc479659333@nixpkgs.nixlore.dev>
In-Reply-To: <94637.patch.04fffd6cae88@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.patch.04fffd6cae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r479659333
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,18 +67,18 @@ in stdenv.mkDerivation {
> [...]
> -        "${lib.getLib stdenv.glibc}/lib"
> -      ];
> +      libPath = (lib.concatStringsSep " "
> +        (builtins.map (x: ''\"-L${x}\"'') [
> +          "${lib.getLib libgccjit}/lib"
> +          "${lib.getLib libgccjit}/lib/gcc/${targetPlatform.config}/${libgccjit.version}"
> +          "${lib.getLib stdenv.cc.cc}/lib"
> +          "${lib.getLib stdenv.libc}/lib"

This should be`"${lib.getLib stdenv.glibc}/lib"` on linux.

Darwin:
```
nix-repl> lib.getLib stdenv.libc
«derivation /nix/store/wnjrqkzrw5qfr2yxkpic0d9r15xkza6k-Libsystem-osx-10.12.6.drv»
```

Linux:
```
nix-repl> lib.getLib stdenv.libc
error: attribute 'libc' missing, at (string):1:12
```
