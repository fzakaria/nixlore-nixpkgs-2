From: "snnn" <snnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sun, 21 May 2023 01:03:40 +0000
Message-ID: <226734.rc1199678784@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1180742262@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1180742262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1199678784
X-GitHub-Login: snnn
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

I have seen this error before. ONNX Runtime 1.15.0 will be released in next week. It will use eigen 3.4.0.  But I don't see this build error anymore. I am also curious what gets changed.
