From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix rocksdb build under mingw64
Date: Fri, 10 Feb 2023 04:05:15 +0000
Message-ID: <215502.rc1102252681@nixpkgs.nixlore.dev>
In-Reply-To: <215502.patch.8605d6c6a6ed@nixpkgs.nixlore.dev>
References: <215502@nixpkgs.nixlore.dev> <215502.patch.8605d6c6a6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215502#discussion_r1102252681
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -65,7 +69,7 @@ stdenv.mkDerivation rec {
>  
>    preInstall = ''
>      mkdir -p $tools/bin
> -    cp tools/{ldb,sst_dump} $tools/bin/
> +    cp tools/{ldb,sst_dump}${stdenv.buildPlatform.extensions.executable} $tools/bin/

Sorry for the regression! This should be hostPlatform.

```suggestion
    cp tools/{ldb,sst_dump}${stdenv.hostPlatform.extensions.executable} $tools/bin/
```
