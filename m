From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Mon, 28 Aug 2023 22:37:43 +0000
Message-ID: <250626.rc1308024655@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1308024655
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

> What would be the use case? texlive.tlpdb.xz is an index of a TeX Live archive which must live in the same tree as the packages, if it is local, the assumption is that the packages are local as well (e.g. that's how tlmgr works).

The use case I had in mind is "I want to change a lot of stuff and think changing the tlpdb is easier than fiddling around with the tlpdb overrides", but "a lot of stuff" is severely limited if one cannot change the actual package sources that are referenced. So not supporting this after all might be fine after all. Or checking `tlpdb.passthru.urls` first and only using `tlpdb.urls` if it doesn't exist to allow the user to supply any `tlpdbxz`/`url` combination, regardless of whether that makes sense or not.

The more I think about it, the more I like your proposal :+1:
