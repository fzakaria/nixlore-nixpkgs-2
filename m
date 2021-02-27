From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sat, 27 Feb 2021 12:23:17 +0000
Message-ID: <114449.rc584114921@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc583785805@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc583785805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r584114921
X-GitHub-Login: fare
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

I see that most files in nixpkgs use `[` rather than `[[`. Is the shell used 100% guaranteed to be bash? In this case, then yes, `[[` might make more sense.
