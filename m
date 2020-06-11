From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: don't move pam files on Darwin
Date: Thu, 11 Jun 2020 14:32:56 +0000
Message-ID: <90139.rc438831605@nixpkgs.nixlore.dev>
In-Reply-To: <90139.patch.1f13d6506f39@nixpkgs.nixlore.dev>
References: <90139@nixpkgs.nixlore.dev> <90139.patch.1f13d6506f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90139#discussion_r438831605
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -201,12 +201,12 @@ server = stdenv.mkDerivation (common // {
>      chmod +x "$out"/bin/wsrep_sst_common
>      rm "$out"/bin/{mariadb-client-test,mariadb-test,mysql_client_test,mysqltest}
>      rm -r "$out"/data # Don't need testing data
> -    mv "$out"/OFF/suite/plugins/pam/pam_mariadb_mtr.so "$out"/share/pam/lib/security
> -    mv "$out"/OFF/suite/plugins/pam/mariadb_mtr "$out"/share/pam/etc/security
>      rm -r "$out"/OFF

The `"$out"/OFF` directory is removed here, before the plugins are moved from it.
