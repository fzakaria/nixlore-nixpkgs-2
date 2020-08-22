From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Sat, 22 Aug 2020 06:09:13 +0000
Message-ID: <95824.rc475052388@nixpkgs.nixlore.dev>
In-Reply-To: <95824.patch.59eecacd2d2c@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev> <95824.patch.59eecacd2d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#discussion_r475052388
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/2/default.nix b/pkgs/development/python-modules/tensorflow/2/default.nix
> @@ -392,6 +386,8 @@ in buildPythonPackage {
>    postFixup = lib.optionalString cudaSupport ''
>      find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
>        addOpenGLRunpath "$lib"
> +
> +      patchelf --set-rpath "${cudatoolkit.lib}/lib:${cudnn}/lib:${nccl}/lib:$(patchelf --print-rpath "$lib")" "$lib"

```suggestion
      patchelf --set-rpath "${cudatoolkit}/lib:${cudatoolkit.lib}/lib:${cudnn}/lib:${nccl}/lib:$(patchelf --print-rpath "$lib")" "$lib"
```

Because currently libcublas, libcurand, etc. are not found.
