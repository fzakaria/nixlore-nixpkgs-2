From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Tue, 25 Apr 2023 19:21:23 +0000
Message-ID: <226734.rc1176944856@nixpkgs.nixlore.dev>
In-Reply-To: <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1176944856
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

Is there a way to re-use the prebuilt versions already in nixpkgs?

This is essentially package vendoring which has a lot of downsides in terms of security and staleness.
