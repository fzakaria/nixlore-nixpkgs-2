From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Thu, 24 Aug 2023 11:35:05 +0000
Message-ID: <250621.rc1304193196@nixpkgs.nixlore.dev>
In-Reply-To: <250621.rc1300744838@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.rc1300744838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1304193196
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

> I thought of that too, but somehow it does not fit here as you can't use texlive without an environmen

Fully agree. The best we could do to mitigate the problem is naming it `texlive-bin` (after all, `texlive-bin.withPackages (p: [ ... ])` does make sense) while adding the new `texlivePackages`, `texliveFull` etc toplevels and keeping `texlive` for a compat layer. But this would still feel a little weird imho.

> I do wonder about the rationale behind the split core/core-big.

I checked the log and it has been like that ever since the rewrite in https://github.com/NixOS/nixpkgs/commit/22fd6e1e4c52f8ab0651409812f9c53a59c1077c. I can't find a PR or a discussion on the mailing list about that.

> Was it about closure size? Compilation time? 

I don't see either of these as a issue as different outputs yield different store-paths that can also be substituted individually. And if anything, the cumulated build time of the separate derivations should be higher than if there was only one as the configure scripts has to be run multiple times. There only is a benefit if someone doesn't use the cache and wants a minimal installation or when cross-compiling (But even compiling `bin.core` just for tangle is rather wasteful, so it probably wasn't too much of a concern) -- And both of these are imho unimportant edge cases.

> Since easy overriding will be a new thing, would it be enough to put a huge disclaimer that the internal bin.core will be reviewed and may change before the next release? Take some pressure off of getting every little detail right in one go.

Setting the expectations right is always a good idea. We could also discourage external uses of `texlive.bin` by adding an eval-warning to the attribute in the compat fixups once external users can use `texlivePackages.foo`. (This still requires some changes though. Some pdf viewers depend on `texlive.bin.core` for libsynctex, which is not contained in the `synctex` bin container.)
