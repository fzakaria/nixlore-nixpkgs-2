From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Mon, 16 Oct 2023 19:57:27 +0000
Message-ID: <260745.rc1361203679@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1359984857@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1359984857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1361203679
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -152,10 +205,24 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DCMAKE_CUDA_ARCHITECTURES=${cudaArchitecturesString}"
>    ];
>  
>    doCheck = true;
>  
> +  checkPhase = ''
> +    true
> +  '';

Indeed it's a hack to disable the check phase but still have check dependencies available, I briefly mention it under 2. in my original comment. The update in #258392 [passes gtest explicitly](https://github.com/NixOS/nixpkgs/pull/258392/files#diff-7ac55e78d519c234b2652de54ba5e5c103a50d56153e2ae0a5b2d975dbc6ba9dR144) so I'm hopeful either that fixes it, or gtest should be moved to nativeBuldDependencies. Either way, this is a hack that will need to be fixed.
