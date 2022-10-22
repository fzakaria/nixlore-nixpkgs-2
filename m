From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx, python3Packages.skl2onnx: fix build
Date: Sat, 22 Oct 2022 23:24:43 +0000
Message-ID: <197194.rc1002598130@nixpkgs.nixlore.dev>
In-Reply-To: <197194.patch.e3c3ef9bf9f0@nixpkgs.nixlore.dev>
References: <197194@nixpkgs.nixlore.dev> <197194.patch.e3c3ef9bf9f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197194#discussion_r1002598130
X-GitHub-Login: acairncross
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

I think
```suggestion
      --replace "protobuf >= 3.12.2, < 4.0.0" ""
```
would be safer. In fact I see that that's what they've done upstream: https://github.com/onnx/onnx/pull/4535. (Ideally we would use the upstream patch using `fetchpatch` but I get some issues with the PyPI line endings when applying the patch.)
