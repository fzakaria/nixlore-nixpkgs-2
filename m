From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Tue, 22 Aug 2023 07:18:40 +0000
Message-ID: <250621.rc1301136432@nixpkgs.nixlore.dev>
In-Reply-To: <250621.rc1300744838@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.rc1300744838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1301136432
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

using `import ./tlpdb-overrides.nix { inherit bin tlpdb tlpdbxz tl lib coreutils findutils gawk getopt ghostscript_headless gnugrep gnumake gnupg gnused gzip ncurses perl ps2eps python3 ruby zip; }` would certainly work, I just went for callPackage to avoid having to name each of the arguments yet another time. 
In the long run, having to add a program in three different places every time one wants to change the overrides would be rather annoying, but as the goal is to transform to the scope anyway, I don't think it really matters.
 
But when using `callPackage`, the now unused arguments at the top of `default.nix` should have been removed, so I'll have to update this PR anyway. I'll switch to `import` to make things more consistent.
