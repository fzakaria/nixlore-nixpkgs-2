From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 11 Apr 2023 20:39:09 +0000
Message-ID: <221652.rc1163305010@nixpkgs.nixlore.dev>
In-Reply-To: <221652.patch.b73d050aa7ec@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.patch.b73d050aa7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1163305010
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -55,6 +67,13 @@ in buildPythonPackage {
>    postFixup = let
>      rpath = lib.makeLibraryPath [ stdenv.cc.cc.lib ];
>    in ''
> +    pushd $out/${python.sitePackages}/torch/lib
> +      LIBNVRTC=`ls libnvrtc-* |grep -v libnvrtc-builtins`
> +      if [ ! -z "$LIBNVRTC" ] ; then
> +        ln -s "$LIBNVRTC" libnvrtc.so

I have a feeling that using the nix-packaged libnvrtc (`"${cudaPackages.cuda_nvrtc}/lib/libnvrtc.so"`) should be less fragile. At the very list, we have control over it
