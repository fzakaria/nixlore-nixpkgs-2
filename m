From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Mon, 04 Sep 2023 19:32:55 +0000
Message-ID: <250626.rc1315174688@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1315174688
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

Ah, there's another piece of design I need to complete `buildEnv`. We are converging on:
- `.override` to change the inputs (e.g. `ghostscript = ghostscriptX`, or `enableStatic = true`); standard `callPackage` but possibly extra wrappers to allow `texlive.combine.scheme-small.override`
- `.overrideAttrs` to modify the `core` derivation, `passthru.tlpdbxz` and similar; based on `mkDerivation (finalAttrs: _)`
- `.overrideScope` to modify `texlive.pkgs` while respecting interdependencies; carefully lifted to `texlive` for convenience
- `.withPackages` to create/add packages to a combined environment

Presumably all of the above methods can be called anywhere, in any order (even `.withPackages (_)).override`?).

But now we have the config arguments of `buildEnv`: `extraOutputsToInstall`, `paperSize`. Some options:
1. `.override`: pass them as global argument (no easy composition)
2. `.overrideAttrs`: set them in `passthru` (ugly but composable)
3. local `.override`: just replace the top `.override` – this is the Python solution `buildEnv.override` (same composability problems as 1.)
4. `.overrideConfig` / `.withConfig`: one replaces the config, one *adds* config, e.g. *more* outputs; not exposed at top level, just in combined schemes, for clarity (good composability via `.overrideConfig (prev: ...)`, of which `.withConfig` is just a special case)
5. `.overrideEnv`: like `.overrideConfig` but emphasis on what receives the override (but no `.withEnv` because it is unreadable)

Any other approaches? Now that I listed them, I prefer 4. over the others, but maybe only because it's more fleshed out.

We might still use 2. internally, so that it composes correctly for free, and write `.overrideConfig` the same way we lift `.overrideScope`.

(Side note: we have to split `core` anyway because we can't quite split the libraries, and we need a small `dev` output for Kpathsea and synctex. Otherwise we also get the LuaTeX library, which is a few MBs.)
