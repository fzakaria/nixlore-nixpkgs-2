From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Sun, 03 Sep 2023 16:05:53 +0000
Message-ID: <250626.rc1314282157@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1314282157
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

> I think having a single "real" top level attribute `texliveBin`

Yes, I agree actually. I had in mind `texlive` as scheme-infraonly, but that just seems to complicate things. So `texlive` as (uninstallable) binaries and `withPackages` on top?

I would still prefer for the overrides to look identical to you override a normal derivation, so e.g. we should be using
```
texlive.overrideAttrs (_: { src = /*...*/; version = "2020"; })
```
In practice, I would prefer `texlive2023 = callPackage ./.../2023.nix { };` with `2023.nix` written using `overrideAttrs`. Not quite the same as the other interpreters, but I would say that it is a good thing here.

For `tlpdbxz`, I am tempted to say it should be `texlive.passthru.tlpdbxz` and overrideable via `overrideAttrs`, at least until we figure where to fit tlcontrib? Mostly to avoid the `stable.nix` wrapper with its own `override` thing.

At any rate, you are convincing me that `texlive` should just be the binaries with lots of `passthru` – the content of which needs to be spelled out. In the meanwhile, that's enough to finish `buildEnv` and `withPackages`.

Re xindy, which I keep forgetting about (darwin!), we must keep building it separately apparently. I gather it needs a full scheme incl. formats to build the inputenc module so we can't avoid the circular dependency. We could do the equivalent of
```nix
xindy = texliveBinaries.overrideAttrs (prev: {
  configureFlags = prev.configureFlags ++ [ "--disable-all-pkgs" "--enable-xindy" ];
  nativeBuildInputs = prev.nativeBuildInputs ++ [ scheme-basic.withPackages/*...*/ ];
}
```
within the packages scope, so that `src` and other build configs are consistent in face of overrides.
