From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 28 Sep 2023 12:56:12 +0000
Message-ID: <235226.rc1340107562@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1259902437@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1259902437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1340107562
X-GitHub-Login: natsukium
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

The build should have failed because protoc could not find zlib. 
I don't know if it was due to a version bump or my mistake, but this hack was no longer needed.
