From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix 32 bit mysql mariadb test using MyRocks
Date: Mon, 26 Oct 2020 08:27:03 +0000
Message-ID: <101504.rc511786160@nixpkgs.nixlore.dev>
In-Reply-To: <101504.rc511194003@nixpkgs.nixlore.dev>
References: <101504@nixpkgs.nixlore.dev> <101504.rc511194003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101504#discussion_r511786160
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
> @@ -185,7 +185,6 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
>      mariadb.succeed(
>          "echo 'use testdb; drop table rocksdb;' | sudo -u testuser mysql -u testuser"
>      )
> -  '' + pkgs.stdenv.lib.optionalString pkgs.stdenv.isx86_64 ''

Sorry I didn't read your initial comment correctly. It should be fine now
