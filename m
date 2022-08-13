From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sat, 13 Aug 2022 19:46:57 +0000
Message-ID: <186484.rc945183485@nixpkgs.nixlore.dev>
In-Reply-To: <186484.r1071992544@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.r1071992544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r945183485
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/bootstrap-build/default.nix b/pkgs/os-specific/serenity/bootstrap-build/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    runHook preConfigure
> +
> +    export SERENITY_SOURCE_DIR=$PWD
> +    mkdir -p Toolchain/Local
> +    ln -s ${bootstrap-toolchain} Toolchain/Local/${serenity_arch}
> +    patchShebangs Meta/
> +
> +    cmake -S Meta/CMake/Superbuild -B Build/superbuild -GNinja \

The Superbuild CMakeLists.txt sets the UCD_PATH and TZDB_PATH to `./Build/UCD` and `./Build/CLDR` respectively.

I suspect that the build will try to download them here, and then you replace them with the versions below? That seems kind of weird

You should copy the files to that final location before running the cmake invocation, and it should stop trying to download the files and use the pre-installed ones in the "final" directory without hitting the network

```
    "-DUCD_PATH:STRING=${SERENITY_BUILD_DIR}/UCD"
    "-DCLDR_PATH:STRING=${SERENITY_BUILD_DIR}/CLDR"
 ```
