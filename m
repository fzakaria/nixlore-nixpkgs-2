From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix rocksdb build under mingw64
Date: Thu, 09 Feb 2023 13:43:57 +0000
Message-ID: <215502.rc1101480078@nixpkgs.nixlore.dev>
In-Reply-To: <215502.patch.8605d6c6a6ed@nixpkgs.nixlore.dev>
References: <215502@nixpkgs.nixlore.dev> <215502.patch.8605d6c6a6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215502#discussion_r1101480078
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -63,10 +67,13 @@ stdenv.mkDerivation rec {
>    # otherwise "cc1: error: -Wformat-security ignored without -Wformat [-Werror=format-security]"
>    hardeningDisable = lib.optional stdenv.hostPlatform.isWindows "format";
>  
> -  preInstall = ''
> +  preInstall = (if stdenv.hostPlatform.isWindows then ''
> +    mkdir -p $tools/bin
> +    cp tools/{ldb,sst_dump}.exe $tools/bin/

```suggestion
  preInstall = ''
    mkdir -p $tools/bin
    cp tools/{ldb,sst_dump}${stdenv.buildPlatform.extensions.executable} $tools/bin/
```
