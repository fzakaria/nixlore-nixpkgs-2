From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Mon, 28 Aug 2023 18:50:16 +0000
Message-ID: <250626.rc1307786470@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1307786470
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

I don't really like the interface you suggest, but we definitely should think about how to handle tlcontrib now.

Just taking a `repos`-list parameter makes overriding incredibly clumsy, and I don't think we colud possibly need the full power of that anyway -- There are no other third party repositories. The binary sources should be kept separate as they don't really belong to one of the repositories.

How about separate `src` and `binversion` attributes and an attrset `repos`, where each attribute is itself an attribute with `tlpdb` and `mirrors` and optional `version`, `hash` and `fixedHashes` attributes? One small downside is that it's not as obvious in which order the nixified `tlpdb`s are folded in case of conflicts. Alternatively, I'd also like naming the attribute `extraRepos` and keeping the attributes for texlive at the toplevel to keep overriding easy.

We could combine the version numbers into something like `2023+texlive-20230828+tlcontrib-20230828`, which sounds incredibly awkward, but is accurate!
