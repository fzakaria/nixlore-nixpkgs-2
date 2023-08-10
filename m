From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-conduit: 0.5.0 -> 0.6.0
Date: Thu, 10 Aug 2023 20:41:25 +0000
Message-ID: <248409.rc1290657953@nixpkgs.nixlore.dev>
In-Reply-To: <248409.patch.f8e105c51347@nixpkgs.nixlore.dev>
References: <248409@nixpkgs.nixlore.dev> <248409.patch.f8e105c51347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248409#discussion_r1290657953
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -37,8 +37,8 @@ rustPlatform.buildRustPackage rec {
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> -  ROCKSDB_INCLUDE_DIR = "${rocksdb_6_23}/include";
> -  ROCKSDB_LIB_DIR = "${rocksdb_6_23}/lib";
> +  ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
> +  ROCKSDB_LIB_DIR = "${rocksdb}/lib";

```suggestion
  env = {
    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
  };
```
Except, can't we just put rocksdb into `buildInputs`? <del>Works on my setup.</del>
