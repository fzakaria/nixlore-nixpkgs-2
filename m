From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Fri, 16 Jun 2023 09:05:45 +0000
Message-ID: <226734.rc1231989871@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1180742262@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1180742262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1231989871
X-GitHub-Login: SuperSandro2000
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

Is there one or two patches we can fetch to fix this? We don't want to vendor.
