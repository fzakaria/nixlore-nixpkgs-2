From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Support iOS 13 in cross
Date: Thu, 23 Jul 2020 14:05:24 +0000
Message-ID: <93596.rc459475221@nixpkgs.nixlore.dev>
In-Reply-To: <93596.rc458947250@nixpkgs.nixlore.dev>
References: <93596@nixpkgs.nixlore.dev> <93596.rc458947250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93596#discussion_r459475221
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode/sdk-pkgs.nix b/pkgs/os-specific/darwin/xcode/sdk-pkgs.nix
> @@ -51,9 +49,9 @@ rec {
> [...]
>        echo "-isystem ${sdk}/usr/include${lib.optionalString (lib.versionAtLeast "10" sdk.version) " -isystem ${sdk}/usr/include/c++/4.2.1/ -stdlib=libstdc++"}" >> $out/nix-support/cc-cflags
>      '' + stdenv.lib.optionalString (sdk.platform == "iPhoneSimulator") ''
> -      echo "-mios-simulator-version-min=${minSdkVersion}" >> $out/nix-support/cc-cflags
> +      echo "-Wl,-platform_version,ios-sim,${targetPlatform.minSdkVersion or "9.0"},${sdk.version}" >> $out/nix-support/cc-cflags
>      '' + stdenv.lib.optionalString (sdk.platform == "iPhoneOS") ''
> -      echo "-miphoneos-version-min=${minSdkVersion}" >> $out/nix-support/cc-cflags
> +      echo "-Wl,-platform_version,ios,${targetPlatform.minSdkVersion or "9.0"},${sdk.version}" >> $out/nix-support/cc-cflags
>      '';

It sends the min sdk version to the linker, but not the sdk version. It looks like this might fix that:

https://reviews.llvm.org/D71579
