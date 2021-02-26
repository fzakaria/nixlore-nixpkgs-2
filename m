From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Fri, 26 Feb 2021 17:05:32 +0000
Message-ID: <114449.rc583785805@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r583785805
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

```suggestion
        (
          cd $out/gerbil
          bins=$(find ../gerbil/bin -type f)
          if [[ -n $bins ]] ; then
            (
              mkdir -p ../bin
              cd ..
              ln -s $bins bin
            )
          fi
        )
```
