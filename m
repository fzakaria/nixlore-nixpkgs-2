From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:38:02 +0000
Message-ID: <114449.rc588961639@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc583785805@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc583785805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961639
X-GitHub-Login: SuperSandro2000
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

shell is always bash and [ should always be replaced with [[ because it has less pitfalls.
