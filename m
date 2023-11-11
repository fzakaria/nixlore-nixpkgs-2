From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 11 Nov 2023 04:09:36 +0000
Message-ID: <260745.rc1390117226@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1370913884@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1370913884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1390117226
X-GitHub-Login: Cryolitia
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

fixed in https://github.com/microsoft/onnxruntime/commit/87744e55faa8c7570d17f29f54f2ffdb8b702d04
