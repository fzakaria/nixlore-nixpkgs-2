From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Tue, 22 Aug 2023 13:05:04 +0000
Message-ID: <250621.rc1301618444@nixpkgs.nixlore.dev>
In-Reply-To: <250621.rc1300744838@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.rc1300744838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1301618444
X-GitHub-Login: apfelkuchen6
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

I see your point, This isn't really a concern for all the other scopes where overriding things outside of the scope for the whole scope isn't really a thing that makes sense, but it might make sense for texlive.

It should still be possible to override the inputs with something like
```
texlive.overrideScope (self: super: { callPackage = super.newScope { perl = ... ; }; })
```
or by just inserting perl into the scope with
```
texlive.overrideScope (self: super: { perl = ...; })
```
But this isn't a pattern that I have seen anywhere yet and would probably require some explicit documentation.
