From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Sun, 03 Sep 2023 17:05:53 +0000
Message-ID: <250626.rc1314289662@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1314289662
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

> Yes, I agree actually. I had in mind texlive as scheme-infraonly, but that just seems to complicate things. So texlive as (uninstallable) binaries and withPackages on top?

Do you know whether it's possible to make it actually uninstallable (i.e. fail eval).  Setting `outputsToInstall = []` just makes installing it a noop, right? I'm slightly worried about users being frustrated when installing `texlive` doesn't work, but I'm probably overthinking this. Adding a helpful description is probably enough for most users.

But yes, this structure sounds like the most sensible to me. We could even attach `tests.texlive` as `passthru.tests` to `texlive` to have ofborg automagically build the tests when a commit starts with `texlive: `.

> `texlive.overrideAttrs (_: { src = /*...*/; version = "2020"; })`

This is definitely better than having to use `.override`. Also using `.overrideAttrs` for tlpdb also sounds logical. We should definitely make sure that the mechanism we choose for the package overrides is sufficiciently composable such that when a users uses it on texlive-2023, they don't remove the previous 2023-specific overrides (so we probably don't want to just copy python, see #44426).

> ```
> xindy = texliveBinaries.overrideAttrs (prev: {
>  configureFlags = prev.configureFlags ++ [ "--disable-all-pkgs" "--enable-xindy" ];
>  nativeBuildInputs = prev.nativeBuildInputs ++ [ scheme-basic.withPackages/*...*/ ];>
> }
> ```

That looks like a neat solution. Hopefully later configure flags override the behaviour of the former ones.
