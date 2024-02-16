From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 16 Feb 2024 23:58:48 +0000
Message-ID: <260745.rc1493085708@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1493085708
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -159,23 +194,31 @@ stdenv.mkDerivation rec {
> [...]
>        "-Wno-error=unused-but-set-variable"
>      ];
>    };
>  
> -  doCheck = true;
> +  doCheck = !cudaSupport;
> +
> +requiredSystemFeatures = lib.optionals cudaSupport [ "big-parallel" ];

Is this github or something happened to the indent?
