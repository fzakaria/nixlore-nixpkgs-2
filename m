From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] python3Packages.protobuf: fix drv version
Date: Wed, 26 Oct 2022 20:21:49 +0000
Message-ID: <194111.rc1006150855@nixpkgs.nixlore.dev>
In-Reply-To: <194111@nixpkgs.nixlore.dev>
References: <194111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194111#discussion_r1006150855
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -47,6 +47,8 @@ buildPythonPackage rec {
>      patchShebangs tools/protoc-gen-mypy.py
>      substituteInPlace tools/protoc-gen-mypy.sh.in \
>        --replace "/bin/bash" "${bash}/bin/bash"
> +    substituteInPlace requirements.txt \
> +      --replace 'protobuf >= 3.12.2, <= 3.20.1' 'protobuf'

This has been done in #197194
