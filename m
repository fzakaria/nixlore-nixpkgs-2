From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: Build with cmake
Date: Thu, 08 Jun 2023 16:11:42 +0000
Message-ID: <236510.rc1223272610@nixpkgs.nixlore.dev>
In-Reply-To: <236510.patch.9640ca232dde@nixpkgs.nixlore.dev>
References: <236510@nixpkgs.nixlore.dev> <236510.patch.9640ca232dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236510#discussion_r1223272610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jsonnet/default.nix b/pkgs/development/compilers/jsonnet/default.nix
> @@ -12,28 +12,21 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [ jekyll ];
> +  nativeBuildInputs = [ jekyll cmake ];
> +  buildInputs = [ gtest ];
>  
> -  enableParallelBuilding = true;
> +  cmakeFlags = ["-DBUILD_STATIC_LIBS=ON" "-DUSE_SYSTEM_GTEST=ON" ];

This should probably be depended on ``stdenv.hostPlatform.isStatic``
