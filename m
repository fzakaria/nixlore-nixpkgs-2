From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Mon, 16 Oct 2023 19:26:28 +0000
Message-ID: <260745.rc1361175658@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1359984857@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1359984857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1361175658
X-GitHub-Login: samuela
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

why not `doCheck = false;`?
