From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Fri, 28 Apr 2023 17:47:19 +0000
Message-ID: <226734.rc1180669988@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1176944856@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1176944856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1180669988
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -85,17 +153,31 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DFETCHCONTENT_SOURCE_DIR_FLATBUFFERS=${flatbuffers}"
> +    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest}"
> +    "-DFETCHCONTENT_SOURCE_DIR_GSL=${gsl}"
> +    "-DFETCHCONTENT_SOURCE_DIR_MICROSOFT_WIL=${wil}"
> +    "-DFETCHCONTENT_SOURCE_DIR_MP11=${mp11}"
> +    "-DFETCHCONTENT_SOURCE_DIR_ONNX=${python3Packages.onnx.src}"
> +    "-DFETCHCONTENT_SOURCE_DIR_PYTORCH_CPUINFO=${pytorch_cpuinfo}"
> +    "-DFETCHCONTENT_SOURCE_DIR_SAFEINT=${safeint}"

Fair enough, I struggled with this as well when I tried packaging it ~2 year ago.
