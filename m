From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Wed, 23 Aug 2023 11:15:51 +0000
Message-ID: <250621.rc1302865214@nixpkgs.nixlore.dev>
In-Reply-To: <250621.rc1300744838@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev> <250621.rc1300744838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#discussion_r1302865214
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

I think we might have talked past each other.

If the texlive toplevel explicitly lists perl as one of its arguments and manually distributes this argument to the other functions/files (like tlpdb-overrides.nix) as it's currently done, it is possible to change the perl used throughout texlive with `texlive.override { perl = ... }`.

However, in #250626 this no longer is case. There, the perl argument expected by tlpdb-overrides.nix is provided by `texlive.callPackage`. `texlive.callPackage` provides the arguments tlpdb-overrides.nix expects from an attrset that should (I don't know how to verify) look something like
```
pkgs // pkgs.xorg 
     // pkgs.texlive 
     // { inherit (args-to-tl) tlpdb tlpdbxzHash src version mirrors useFixedHashes fixedHashes }
     // { ghostscript = pkgs.ghostscript_headless; harfbuzz = pkgs.harfbuzz.override { withIcu = true; withGraphite2 = true; };
```
The `pkgs // pkgs.xorg` comes from `pkgs.newScope`,` pkgs.texlive` comes from the `makeScopeWithSplicing` in texlive and the remaining args are added manually in 
https://github.com/NixOS/nixpkgs/blob/4833e3883299f02c463c1afd2d5667481e8117e3/pkgs/tools/typesetting/tex/texlive/default.nix#L36-L39

This implies that the perl passed by `texlive.callPackage` to `tlpdb-overrides.nix` can by overridden by putting a perl attribute inside `pkgs.texlive` with `texlive.overrideScope (self: super: { perl = ...; })`:

```
Added 20063 variables.
nix-repl> getPerl = { perl }: perl                                                 

nix-repl> texlive.callPackage getPerl {}                                           
«derivation /nix/store/kpfm50yy4r21h5vm5666ll84ad3g7rj4-perl-5.38.0.drv»

nix-repl> (texlive.overrideScope (_: _: { perl = "foo"; })).callPackage getPerl {}
"foo"
```
