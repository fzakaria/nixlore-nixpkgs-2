From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sat, 15 Apr 2023 11:52:54 +0000
Message-ID: <201027.rc1167483044@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.89bb0ed91bd5@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.89bb0ed91bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1167483044
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -140,104 +72,78 @@ let
> [...]
> -    # prepare
> -    export HOME=$depsFolder
> -    export PUB_CACHE=''${PUB_CACHE:-"$HOME/.pub-cache"}
> -    export ANDROID_EMULATOR_USE_SYSTEM_LIBS=1
> -
> -    # binaries need to be patched
> -    autoPatchelf -- "$depsFolder"
> +    diff -u pubspec.yaml "$deps/pubspec/pubspec.yaml"

```suggestion
    diff -u pubspec.yaml "$deps/pubspec/pubspec.yaml || echo 'The pubspec.yaml of the project derivation differs from the one in the dependency derivation. You most likely forgot to update the vendorHash while updating the sources.'  1>&2
```

 `echo 1>&2` outputs to stderr.
