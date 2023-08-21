From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Mon, 21 Aug 2023 23:25:07 +0000
Message-ID: <250621.rc1300744838@nixpkgs.nixlore.dev>
In-Reply-To: <250621.patch.babce2f26a75@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.patch.babce2f26a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1300744838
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

why not just
```suggestion
    overrides = import ./tlpdb-overrides.nix { ... } { inherit bin tlpdb tlpdbxz tl; };
```
in this case? given we don't have a scope yet at this stage
