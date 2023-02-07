From: "doriath" <doriath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Tue, 07 Feb 2023 20:40:04 +0000
Message-ID: <212165.rc1099201870@nixpkgs.nixlore.dev>
In-Reply-To: <212165.rc1095379264@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.rc1095379264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1099201870
X-GitHub-Login: doriath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpc_cli/default.nix b/pkgs/tools/networking/grpc_cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  configurePhase = "true";
> +  buildPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p cmake/build
> +    cd cmake/build
> +    cmake -DgRPC_BUILD_TESTS=ON ../..
> +    make grpc_cli
> +  '';

I also added cmakeFlags and it worked. Thank you!
