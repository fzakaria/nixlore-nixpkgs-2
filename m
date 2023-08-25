From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Fri, 25 Aug 2023 18:44:11 +0000
Message-ID: <250621.rc1306030143@nixpkgs.nixlore.dev>
In-Reply-To: <250621.rc1300744838@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.rc1300744838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1306030143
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

> The best we could do to mitigate the problem is naming it `texlive-bin` (after all, `texlive-bin.withPackages (p: [ ... ])` does make sense) while adding the new `texlivePackages`, `texliveFull` etc toplevels and keeping `texlive` for a compat layer. But this would still feel a little weird imho.

I thought about this more carefully, and we really can't split `texlive-bin` off of the package set. The package set contains all the non-binary stuff, like scripts, documentation, man pages of the core packages. So we would have to generate those containers ourselves, but for little benefit – who would want to upgrade the entire package set to the next year, but keep the old binaries?

Between this, and some experiments I have done today, I am convincing myself that we want top level `texlive`, `texliveYYYY` (essentially aliases of the infraonly scheme, the first one exposing `.combine`), `texliveSchemeAAAA`, `texliveYYYYSchemeAAA` (possibly without 'Scheme'?). Each top level attribute exports the packages directly underneath, with `.pkgs` visible in case of name clashes. At which point, we could export the aliases `texlivePackages`, `texliveYYYYPackages` but for the sole purpose of _searching_.

Actual usage would look like:
```nix
buildInputs = [ texliveSchemeSmall ] ++ (with texliveSchemeSmall; [ libertinus-fonts ]);
texliveSchemeSmall.withPackages (ps: with ps; [ libertinus-fonts ]) # for fontconfig
texliveSchemeSmall.override { extraName = ...; paperSize = ...; }
texliveSchemeSmall.overrideScope (final: prev: ...)
```

Re binaries, let's not forget to open an issue about reviewing `bin.core` after we are done with the rest, and check how we export the libraries like kpathsea, synctex (maybe a `lib` container?).
