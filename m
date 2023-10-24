From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Tue, 24 Oct 2023 23:05:39 +0000
Message-ID: <260745.rc1370913884@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1370913884
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/nvcc-gsl.patch b/pkgs/development/libraries/onnxruntime/nvcc-gsl.patch
> @@ -0,0 +1,32 @@
> [...]
> + endif()
> +
> +-if(onnxruntime_USE_CUDA)
> +-  FetchContent_Declare(
> +-    GSL
> +-    URL ${DEP_URL_microsoft_gsl}
> +-    URL_HASH SHA1=${DEP_SHA1_microsoft_gsl}
> +-    PATCH_COMMAND ${Patch_EXECUTABLE} --binary --ignore-whitespace -p1 < ${PROJECT_SOURCE_DIR}/patches/gsl/1064.patch

Maybe instead of this huge patch we could ask upstream to include the `FIND_PACKAGE_ARGS` stanza in `FetchContent_Declare` in the onnx_USE_CUDA branch? Idk if that would work though: I hope that'd mean "find_package if you can, otherwise fetch and patch", but maybe cmake has other ideas...

Also if the above works, then maybe we could even suggest upstream to patch GSL unconditionally? AFAIU, when they build with cuda off, the patch doesn't have any effect (because, well, `!defined(__NVCC__)`. When they build with cuda on, the patch is significant, but also they would be building _exactly_ the same source tree as without CUDA, no needless divergence
