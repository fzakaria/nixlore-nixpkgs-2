From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: build fuse2fs and add output for fuse2fs
Date: Wed, 23 Mar 2022 03:35:02 +0000
Message-ID: <163882.rc832816619@nixpkgs.nixlore.dev>
In-Reply-To: <163882.rc832797537@nixpkgs.nixlore.dev>
References: <163882@nixpkgs.nixlore.dev> <163882.rc832797537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163882#discussion_r832816619
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -12,11 +13,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1fgvwbj9ihz5svzrd2l0s18k16r4qg3wimrniv71fn3vdcg0shxp";
>    };
>  
> -  outputs = [ "bin" "dev" "out" "man" "info" ];
> +  # fuse2fs adds 14mb of dependencies
> +  outputs = [ "bin" "dev" "out" "man" "info" ]
> +    ++ lib.optionals stdenv.isLinux [ "fuse2fs" ];

yep fixed
