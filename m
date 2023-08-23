From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Wed, 23 Aug 2023 12:48:57 +0000
Message-ID: <250621.rc1302965961@nixpkgs.nixlore.dev>
In-Reply-To: <250621.rc1300744838@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.rc1300744838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1302965961
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -34,392 +34,8 @@ let
> [...]
> -        postUnpack = ''
> -          if [[ "$tlType" == "tlpkg" ]] ; then
> -            xzcat "${tlpdbxz}" | sed -n -e '/^name \(00texlive.config\|00texlive.installation\)$/,/^$/p' > "$out"/texlive.tlpdb
> -          fi
> -        '';
> -      };
> -    }; # overrides
> +    overrides = callPackage ./tlpdb-overrides.nix { inherit bin tlpdb tlpdbxz tl; };

> `pkgs.texlive` should be a single derivation containing everything built from the texlive source tarball and the package set would be implemented as an passthru attribute of it.

I was kind of converging on something slightly different, `texlive` being an alias for `scheme-infraonly` (done in the stupid way: `infraonly // { [previous code] }`, and also a scope for the sole purpose of internal consistency in the face of overrides (think modifying mktexlsr in `texlive.infra`, but also switching between 2022/23). I guess we need to list the realistically configureable bits (e.g. change `ghostscript`, patch a single package) and decide which entry points to offer. But I don't think we have that much of a choice; to keep the package set internally consistent and cross-compilable, we must use `texlive.overrideScope`; for changing global deps, `texlive.override` is already there; for internal patches, `overrideAttrs` suffices, and it would be nice to have `overrideTeXLiveAttrs` for `buildTeXLivePackage` (if we can stabilise its arguments).

Regarding the top level picture, I was going to suggest we remove `recurseForDerivations` and go for `texlive2022Packages`, `texlive2022Small`, etc. at the top level, without changing the internals that much (i.e. keep `bin.core`) and with full backward compatibility lasting one or two release cycles. The other reason for a top level `texlivePackages` so is that many `texlive2022Packages` can be used as build inputs, if we play our cards right. That would save almost 100% of the need for `texlive.combine` within Nixpkgs.
