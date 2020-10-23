From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix 32 bit mysql mariadb test using MyRocks
Date: Fri, 23 Oct 2020 23:18:44 +0000
Message-ID: <101504.rc511194003@nixpkgs.nixlore.dev>
In-Reply-To: <101504.patch.897cd77e6ea3@nixpkgs.nixlore.dev>
References: <101504@nixpkgs.nixlore.dev> <101504.patch.897cd77e6ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101504#discussion_r511194003
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
> @@ -185,7 +185,6 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
>      mariadb.succeed(
>          "echo 'use testdb; drop table rocksdb;' | sudo -u testuser mysql -u testuser"
>      )
> -  '' + pkgs.stdenv.lib.optionalString pkgs.stdenv.isx86_64 ''

readd this line
