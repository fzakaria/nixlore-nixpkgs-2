From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Mon, 01 May 2023 15:57:03 +0000
Message-ID: <226734.rc1181677823@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1180742262@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1180742262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1181677823
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -85,17 +153,31 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
> -    "-Donnxruntime_PREFER_SYSTEM_LIB=ON"
> +    "-DCMAKE_BUILD_TYPE=RELEASE"
> +    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
> +    "-DFETCHCONTENT_QUIET=OFF"
> +    "-DFETCHCONTENT_SOURCE_DIR_ABSEIL_CPP=${abseil-cpp_202206.src}"
> +    "-DFETCHCONTENT_SOURCE_DIR_DATE=${howard-hinnant-date}"
> +    "-DFETCHCONTENT_SOURCE_DIR_EIGEN=${eigen}"

Fails for me on MacOS with the following error. The eigen version is `3.4.0`.
```
In file included from /tmp/nix-build-onnxruntime-1.14.1.drv-0/source/onnxruntime/contrib_ops/cpu/inverse.cc:8:
In file included from /tmp/nix-build-onnxruntime-1.14.1.drv-0/source/onnxruntime/core/util/math_cpuonly.h:68:
In file included from /nix/store/aq0wbcxh58drkasgfr0rkidmmi0liwk0-source/Eigen/Core:358:
/nix/store/aq0wbcxh58drkasgfr0rkidmmi0liwk0-source/Eigen/src/Core/PartialReduxEvaluator.h:57:64: error: no matching function for call to 'pset1'
PacketType packetwise_redux_empty_value(const Func& ) { return pset1<PacketType>(0); }
```
