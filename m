From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: install my_config.h
Date: Thu, 18 Nov 2021 17:14:02 +0000
Message-ID: <146442.rc752456898@nixpkgs.nixlore.dev>
In-Reply-To: <146442.rc752453476@nixpkgs.nixlore.dev>
References: <146442@nixpkgs.nixlore.dev> <146442.rc752453476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146442#discussion_r752456898
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
> @@ -52,6 +52,7 @@ stdenv.mkDerivation {
>      ln -sv mariadb $dev/include/mysql
>      ln -sv mariadb_version.h $dev/include/mariadb/mysql_version.h
>      ln -sv libmariadb.pc $dev/lib/pkgconfig/mysqlclient.pc

> If we symlink the files like this doesn't that make src a depedency of the final package?

we're not symlinking them from the src, instead we're making relative symlinks 
```
ls -l
dr-xr-xr-x root root 17 B Thu Jan  1 02:00:01 1970  mariadb/
lrwxrwxrwx root root  7 B Thu Jan  1 02:00:01 1970  mysql@ ⇒ mariadb
```
