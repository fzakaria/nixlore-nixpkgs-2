From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.4.13 -> 10.4.14
Date: Sun, 16 Aug 2020 13:01:44 +0000
Message-ID: <95158.rc471110468@nixpkgs.nixlore.dev>
In-Reply-To: <95158.patch.d35d99002553@nixpkgs.nixlore.dev>
References: <95158@nixpkgs.nixlore.dev> <95158.patch.d35d99002553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95158#discussion_r471110468
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
> @@ -172,32 +172,32 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
> [...]
>      )
>      mariadb.succeed(
> -        "echo 'use testdb; drop table tokudb;' | sudo -u testuser mysql -u testuser"
> +        "echo 'use testdb; drop table rocksdb;' | sudo -u testuser mysql -u testuser"
>      )
> -
> -    # Check if RocksDB plugin works
> +  '' + pkgs.stdenv.lib.optionalString (!pkgs.stdenv.hostPlatform.isAarch32 && !pkgs.stdenv.hostPlatform.isAarch64) ''

We should better check for architectures supported, not those not supported - TokuDB probably also doesn't run on riscv5 ;)

```suggestion
  '' + pkgs.stdenv.lib.optionalString pkgs.stdenv.isx86_64 ''
```
