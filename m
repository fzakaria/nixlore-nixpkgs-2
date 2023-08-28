From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Mon, 28 Aug 2023 18:00:48 +0000
Message-ID: <250626.rc1307742224@nixpkgs.nixlore.dev>
In-Reply-To: <250626.patch.d3ffe62e7c92@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.patch.d3ffe62e7c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1307742224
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

This line is crucial. It took me a while to understand that any flat TeX Live package scope cannot contain its own tlpdb, because the operator `//` is not lazy enough to allow for that kind of recursion. Hence `texlive` must be a function of TLPDB, or better of the TeX Live repository: the root of the repo (`mirrors`), the hash of texlive.tlpdb.xz (`tlpdbxzHash`), the nixified tlpdb (`tlpdb`), optionally the source of the binaries (`src`), optionally fixed hashes, and some metadata e.g. `version` but also say the snapshot date.

What's missing here is support for other repos, which we should support eventually, for tlcontrib. So we need a suitable generic interface. Best I can suggest, `texlive` should take an ordered list of respositories which are merged in a single package scope, and each repo is an attribute set containing the above `tlpdb`, `hash`, `src`, `mirrors`, and e.g. `extraVersion`, `name` (not sure about `fixedHashes` yet).
