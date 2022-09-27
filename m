From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnx: add Python support to runtime, package onnx-related Python packages
Date: Tue, 27 Sep 2022 14:30:44 +0000
Message-ID: <193188.rc981325385@nixpkgs.nixlore.dev>
In-Reply-To: <193188.patch.f1beeccc6a25@nixpkgs.nixlore.dev>
References: <193188@nixpkgs.nixlore.dev> <193188.patch.f1beeccc6a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193188#discussion_r981325385
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -88,12 +102,18 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
>      # perform parts of `tools/ci_build/github/linux/copy_strip_binary.sh`
>      install -m644 -Dt $out/include \
>        ../include/onnxruntime/core/framework/provider_options.h \
>        ../include/onnxruntime/core/providers/cpu/cpu_provider_factory.h \
>        ../include/onnxruntime/core/session/onnxruntime_*.h
> +  '' + lib.optionalString pythonSupport ''
> +    pip install dist/*.whl --no-index --no-warn-script-location --prefix="$python" --no-cache --no-deps

@jonringer @mweinelt we might be able to use the pipInstallHook here if we make the prefix variable as well as the phase (this is related again to sorted phases).
