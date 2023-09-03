From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Sun, 03 Sep 2023 18:14:34 +0000
Message-ID: <250626.rc1314297386@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1314297386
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

> previous 2023-specific overrides (so we probably don't want to just copy python, see #44426)

Re `packageOverrides`, I'd rather omit it altogether exactly because of that problem. `withPackages` is more obviously more composable (incidentally, it does *not* compose for Python). Presumably we'd have `withConfig` (not the final name) which does the same for other overrides, e.g. `extraOutputsToInstall` gets concatenated, `paperSize` goes through `//`, etc.

So far we seem safe: `texlive.override` changes the inputs, same as rest of Nixpkgs; `texlive.overrideAttrs` changes the binaries and/or `tlpdbxz`, is composable by construction via `prev`, inherited by `xindy` et al. if we play it right; `texlive.pkgs.overrideScope` (possibly lifted/moved to `texlive.overrideScope`) also inherently composable. Then auxiliary methods `withPackages`, `withConfig`, with composability built in.
