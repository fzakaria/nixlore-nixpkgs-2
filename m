From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx, python3Packages.skl2onnx: fix build
Date: Sun, 23 Oct 2022 10:14:18 +0000
Message-ID: <197194.rc1002683862@nixpkgs.nixlore.dev>
In-Reply-To: <197194.rc1002598130@nixpkgs.nixlore.dev>
References: <197194@nixpkgs.nixlore.dev> <197194.rc1002598130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197194#discussion_r1002683862
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -48,6 +48,8 @@ buildPythonPackage rec {
>      substituteInPlace tools/protoc-gen-mypy.sh.in \
>        --replace "/bin/bash" "${bash}/bin/bash"
> 
> +    substituteInPlace  requirements.txt \
> +      --replace "protobuf >= 3.12.2, <= 3.20.1" ""

I thought I fixed, but I could not build onnx (due to conflicting constraints). So I just use `pythonRelaxDepsHook` for both onnx and skl2onnx (as suggested https://github.com/NixOS/nixpkgs/pull/197194#issuecomment-1288060622)
