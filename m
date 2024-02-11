From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sun, 11 Feb 2024 12:47:55 +0000
Message-ID: <260745.rc1485588283@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1485230945@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1485230945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1485588283
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -159,23 +204,29 @@ stdenv.mkDerivation rec {
> [...]
>      NIX_CFLAGS_COMPILE = toString [
>        "-Wno-error=deprecated-declarations"
>        "-Wno-error=unused-but-set-variable"
>      ];
>    };
>  
> -  doCheck = true;
> +  doCheck = !cudaSupport;

Thank you, that seems reasonable at this point.
