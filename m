From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 16 Apr 2023 06:44:53 +0000
Message-ID: <201027.c1510117388@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1510117388
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's common for Dart packages and especially Flutter plugins to require some additional patching for Nix. Take [handy_window](https://pub.dev/packages/handy_window), for example, which is unable to find C/C++ build dependencies without modification.
> 
> I think it might be worthwhile to put packages into derivations to let them be easily patched and overridden. Something along these lines:
> 
>     * A standard `prepareDartPackage` derivation function is added to Nixpkgs. This prepares package sources and applies patches that are useful to all Dart packages.
> 
>     * A map of package names to customized derivation functions that extend `prepareDartPackage` is added.
> 
>     * A new derivation looks through the `fetch-dart-deps` output. It:
>       
>       * Checks if each cached package exists in the aforementioned map.
>       * Creates a derivation (using the generic `prepareDartPackage` function if none other is specified), using the cached package directory as the `src`.
>       * Links the derivation output to same place the original cached package was found.
> 
> 
> This way, most packages will work well without intervention, but those that require modification can be fixed.
> 
> What do you think?

Implementing this is tricky. `handy_window`, for example, requires some include directories to be added to `CFLAGS`.

```dart
{ flutter, fribidi, cairo }:

flutter.buildFlutterApplication rec {
  # ...
  CFLAGS = "-isystem ${fribidi}/include/fribidi -isystem ${cairo.dev}/include";
}
```

I think the easiest way to implement this using the package derivation system I described is with a setup hook that adds to the `CFLAGS` environment variable. The issue here is making sure that the `target` version of the dependencies are used.

A naive approach in the setup hook would be to use substitutions to obtain the include paths:

```nix
{ prepareDartPackage, fribidi, cairo }:
src:

prepareDartPackage {
  inherit src;
  CFLAGS = "-isystem ${fribidi}/include/fribidi -isystem ${cairo.dev}/include";
  setupHook = ./setup-hook.sh;
}
```

```
preConfigureHooks+=(_setupHandyWindowBuildEnv)

_setupHandyWindowBuildEnv() {
  export CFLAGS="$CFLAGS @CFLAGS@"
}
```

This would be problematic in a cross-compiling setup, though, as the substitutions used to create the setup hook would be using host packages, not target packages.

How can we make this work taking the target into account?

The [cc-wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/setup-hook.sh) and [pkg-config-wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/pkg-config-wrapper/setup-hook.sh) deal with a similar situation, but they don't have to deal with paths that are unique to each package. The `fribidi` include here, for example, uses `include/fribidi`, while the `cairo` include just uses `include`.
