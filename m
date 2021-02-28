From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 28 Feb 2021 11:55:04 +0000
Message-ID: <114449.rc584284139@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc583785805@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc583785805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r584284139
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-support.nix b/pkgs/development/compilers/gerbil/gerbil-support.nix
> @@ -59,18 +118,34 @@ rec {
> [...]
> +        if [ -d $out/gerbil/bin ] ; then
> +        (cd $out/gerbil
> +         bins=`find ../gerbil/bin -type f`
> +         if [ -n "$bins" ] ; then
> +          (mkdir -p ../bin
> +           cd ..
> +           ln -s $bins bin)
> +           fi)

I think right now stdenv is guaranteed to use Bash as the shell, but I also agree with you that using Bash-specific version for zero gain in the specifric case is pointless.
