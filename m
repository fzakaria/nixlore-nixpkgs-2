From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sat, 29 Aug 2020 16:13:58 +0000
Message-ID: <94637.rc479664573@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc479659523@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc479659523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r479664573
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,18 +67,18 @@ in stdenv.mkDerivation {
> [...]
>      (lib.optionalString nativeComp (let
> -      libPath = lib.concatStringsSep ":" [
> -        "${lib.getLib libgccjit}/lib/gcc/${targetPlatform.config}/${libgccjit.version}"
> -        "${lib.getLib stdenv.cc.cc}/lib"
> -        "${lib.getLib stdenv.glibc}/lib"
> -      ];
> +      libPath = (lib.concatStringsSep " "
> +        (builtins.map (x: ''\"-L${x}\"'') [

Do you mean for binutils's `ld`? Darwin's `ld` does not support any `-B` options, as far as I can tell.
