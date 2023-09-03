From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Sun, 03 Sep 2023 14:19:57 +0000
Message-ID: <250626.rc1314267373@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1314267373
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -2,79 +2,20 @@
> [...]
> -, libfaketime, asymptote, biber-ms, makeFontsConf
> -, useFixedHashes ? true
> +{ lib
> +, makeScopeWithSplicing', pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget, pkgsHostHost, pkgsHostTarget
>  , recurseIntoAttrs
> +, fetchurl, runCommand
> +, ghostscript_headless, harfbuzz
> +, tlpdb, tlpdbxzHash, src, version, mirrors, useFixedHashes ? true, fixedHashes ? {}

> Now the binaries are a single derivation that is virtually independent of tlpdbxz, although it cannot be used on its own.

But we still have the annoying xindy -> texlive.combined.scheme-small dependency thath needs to be dealt with somehow. I guess we could hardcode the dependency (i.e. also use latex from texlive-2022 to build xindy from texlive-2023, but that's really ugly) or try to move xindy directly to the bin containers and not build it in texliveBin (ugh).

> With this in mind, top level texliveBin, texlive would allow e.g.
>
> ```
> { texlive2023Bin = texliveBin.overrideAttrs (_: { src = /*...*/; version = "2023"; /*...*/; });
>   texlive2023 = texlive.override { texliveBin = texlive2023Bin; tlpdbxz = /*...*/; /*...*/; }; }
> ```

I'm not really sure.

I think having a single "real" top level attribute `texliveBin` that could be used as `((texliveBin.override { src = ..; tlpdb = ...; packageOverrides = ...;})).overrideAttrs (old: { patches = old.patches ++ [ ... ]; });.withPackages (p: [ p.scheme-full ])` and a buch of convience aliases is less confusing and more convenient than separating the package set from the package set completely and managing them seperately. And as it is exactly what the other languages do, it's hopefully not be that hard to implement (well, modulo the annoying `xindy` problem).

> PS: actually, we can make texliveBin work correctly even with the core/core-big/etc split – I just couldn't see that before getting my hands dirty. We could use mkDerivation (finalAttrs: ...) and passthru.xindy, passthru.xpdfopen, passthru.extra so that overrides trickle down correctly. Still awkward, but maybe less awkward than the schemes we have cooked up so far.

I'd rather avoid having half of the binaries in split outputs and the other half attached as passthru attributes. I don't really see the benefit of the separate derivations anyway, so I think Just merging everything (except xindy...) is better.
