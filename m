From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Wed, 23 Aug 2023 22:46:05 +0000
Message-ID: <250621.rc1303616117@nixpkgs.nixlore.dev>
In-Reply-To: <250621.rc1300744838@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.rc1300744838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1303616117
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

> I was mostly suggesting collapsing `texlive.bin` into a single derivation with many outputs that would take the place of the interpreter

I thought of that too, but somehow it does not fit here as you can't use `texlive` without an environment. I do wonder about the rationale behind the split `core`/`core-big`. Was it about closure size? Compilation time? Incidentally, the multi-output derivations have the same problem now: if you override a script in the `tex` output, it won't take because `out` does not get overridden (until we stabilize `buildTeXLivePackage`, which is the correct spot for doing an override).

Since easy overriding will be a new thing, would it be enough to put a huge disclaimer that the internal `bin.core` will be reviewed and may change before the next release? Take some pressure off of getting every little detail right in one go.
