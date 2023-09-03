From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Sun, 03 Sep 2023 11:43:49 +0000
Message-ID: <250626.rc1314240233@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1314240233
X-GitHub-Login: xworld21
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

...and after reviewing and simplifying `core`/`core-big`, I am circling back to the idea of `texlive-bin`. Let's pretend we pull back `core-big`, `xindy`, `xpdfopen` etc. under a single derivation. Let's also pretend that we hardcode the new `binToOutput` (I'll probably do this part anyway, to make upgrades more understandable). Now the binaries are a single derivation that is virtually independent of `tlpdbxz`, although it cannot be used on its own.

With this in mind, top level `texliveBin`, `texlive` would allow e.g.
```nix
{ texlive2023Bin = texliveBin.overrideAttrs (_: { src = /*...*/; version = "2023"; /*...*/; });
  texlive2023 = texlive.override { texliveBin = texlive2023Bin; tlpdbxz = /*...*/; /*...*/; }; }
```
This feels a lot less awkward than overriding `src` and attaching the TeX Live year out of band. Also less awkward than trying to make a scope with binaries and packages in the same tree. An extreme use case: if I want to run a bleeding edge SVN snapshot, I need to override both the binary sources *and* whatever patches are being applied; with `texliveBin`, people should be able to do it without special documentation.

The only oddity is that `texliveBin` cannot be used directly, but we could just set `meta.outputsToInstall = []` like I suggested for TeX Live packages and put a warning in the description. The packages would still form a scope, but without special attributes for binaries.

TL;DR top level `texliveBin` and `texlive` seem to be a lot simpler to implement and use if we put `bin.core` back together, compared to the other ideas we have been trying?

PS: actually, we can make `texliveBin` work correctly even with the `core`/`core-big`/etc split – I just couldn't see that before getting my hands dirty. We could use `mkDerivation (finalAttrs: ...)` and `passthru.xindy`, `passthru.xpdfopen`, `passthru.extra` so that overrides trickle down correctly. Still awkward, but maybe less awkward than the schemes we have cooked up so far.
