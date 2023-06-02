From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 02 Jun 2023 19:50:13 +0000
Message-ID: <234651.rc1214768321@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1210849842@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1210849842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1214768321
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> +# The builders {#chap-builders}
> +
> +A Builder, in the context of Nixpkgs, are functions that produces derivations. (Don't confuse it with the `builder` input argument of function `derivation`, which refers to the path to the executable that builds the derivation.) Such function is usually designed to follow a specific workflow, so that one can produce a package by specifying a few options instead of messing up with the `derivation` function.

Possible candidates:

*   Build function
    *   Existing use referring to the same thing
        *   `androidenv.buildApp` `doc/languages-frameworks/android.section.md` `## Building an Android application {#building-an-android-application}`
            > This build function is particularly useful when it is desired to use
[Hydra](https://nixos.org/hydra): the Nix-based continuous integration solution
to build Android apps.

        *   `xcodeenv.composeXcodeWrapper` `doc/languages-frameworks/ios.section.md` `## Deploying a proxy component wrapper exposing Xcode {#deploying-a-proxy-component-wrapper-exposing-xcode}`
            > The first use case is deploying a Nix package that provides symlinks to the Xcode
installation on the host system. This package can be used as a build input to
any build function implemented in the Nix expression language that requires
Xcode.

    *   Existing use referring to something else
        *   Inside the build process of `pkgs/build-support/rust/build-rust-crate/build-crate.nix`
            > \# configure & source common build functions

*   Build helper
    *   Existing use referring to the same thing
        *   `buildIntegration` `pkgs/tools/networking/dd-agent/integrations-core.nix`
            > \# Build helper to build a single datadog integration package.

    *   Existing use referring to something else
        *   Inside the `meta.description` of the Haskell Hackage package `hein` `pkgs/development/haskell-modules/hackage-packages.nix`
            > An extensible build helper for haskell, in the vein of leiningen

The different use of both candidates doesn't seem to cause confusion. We could just choose from one of them, or come up with something else.
