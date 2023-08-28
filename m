From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Mon, 28 Aug 2023 23:05:22 +0000
Message-ID: <250626.rc1308038999@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1308038999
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

> if we want `withRepos` to essentially `texlive.override { extraRepos = ... }`, it needs “outside access“ to texlive as the override is not available inside the scope.

I guess in my mind there should be a function `makeTeXScope` which takes a repo and generate the attribute set, which is easy to make overrideable in this way. In practice I think `withRepos` would fit into the `applyOverScope` wrapper so we don't need additional code.

The advantage of the `withPackages`, `withRepos` aliases is that they can be made composable. At least I have written `withPackages` so that it adds packages instead of overriding them. But that's an implementation detail, first we have to agree on what a repo is!

> Or checking `tlpdb.passthru.urls` first and only using `tlpdb.urls` if it doesn't exist to allow the user to supply any `tlpdbxz`/`url` combination,

Right, let's take my proposal as a default behaviour but with an obvious override (`passthru.mirrors` though, lest we encourage people to break `find-tarballs.nix`!).
