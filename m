From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 15:22:47 +0000
Message-ID: <235226.rc1259902437@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259902437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  ]);
> +
> +  env = {
> +    CUDAHOSTCXX = "${stdenv.cc}/bin/cc";
> +    NIX_CFLAGS_LINK = lib.optionalString stdenv.isLinux "-fuse-ld=lld";
> +    NIX_LDFLAGS = "-lc -lm";
> +    # protoc uses this variable
> +    LD_LIBRARY_PATH = "${lib.getLib zlib}/lib";

Can we use patchelf instead? LD_LIBRARY_PATH is rather dirty
