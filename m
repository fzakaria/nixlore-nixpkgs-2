From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Wed, 23 Aug 2023 20:42:37 +0000
Message-ID: <250621.rc1303520964@nixpkgs.nixlore.dev>
In-Reply-To: <250621.rc1300744838@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.rc1300744838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1303520964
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

To be clear, I was mostly suggesting collapsing `texlive.bin` into a single derivation with many outputs that would take the place of the interpreter as it allows directly copying the structure of the other language environments without having to deal with the weird situation where we try to copy their interface while having a completely different (and far more complicated) internal structure -- texlive is a remarkably tiny scope where the two members bin and pkgs awkwardly depend on each other. I haven't thought about this (or even tried to implement it) too much, but at first glance this appears like a major simplification without any major drawbacks other than the "interpreter derivation" `pkgs.texlive` having awkward contents for its name. Anyway, this could also be explored some time in the future when the interface with the new top levels is in place and it really only is an implementation detail. 

The fact that compiling xindy requires latex might make this a pipedream anyway. 

I really like your idea for the external interface by the way.
