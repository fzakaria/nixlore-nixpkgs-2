From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnx: fix build
Date: Fri, 19 Mar 2021 22:28:48 +0000
Message-ID: <116959.rc598005358@nixpkgs.nixlore.dev>
In-Reply-To: <116959.rc598001129@nixpkgs.nixlore.dev>
References: <116959@nixpkgs.nixlore.dev> <116959.rc598001129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116959#discussion_r598005358
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -47,6 +47,8 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      patchShebangs tools/protoc-gen-mypy.py
> +    chmod +x tools/protoc-gen-mypy.sh.in
> +    patchShebangs tools/protoc-gen-mypy.sh.in

It worked, thanks!
