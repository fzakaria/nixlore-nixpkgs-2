From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: don't move pam files on Darwin
Date: Thu, 11 Jun 2020 18:31:26 +0000
Message-ID: <90139.rc438990155@nixpkgs.nixlore.dev>
In-Reply-To: <90139.rc438949108@nixpkgs.nixlore.dev>
References: <90139@nixpkgs.nixlore.dev> <90139.rc438949108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90139#discussion_r438990155
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -201,12 +201,12 @@ server = stdenv.mkDerivation (common // {
> [...]
> -    mv "$out"/OFF/suite/plugins/pam/mariadb_mtr "$out"/share/pam/etc/security
> -    rm -r "$out"/OFF
>    '' + optionalString withStorageMroonga ''
>      mv "$out"/share/{groonga,groonga-normalizer-mysql} "$out"/share/doc/mysql
>    '' + optionalString (!stdenv.hostPlatform.isDarwin) ''
> +    mv "$out"/OFF/suite/plugins/pam/pam_mariadb_mtr.so "$out"/share/pam/lib/security
> +    mv "$out"/OFF/suite/plugins/pam/mariadb_mtr "$out"/share/pam/etc/security
> +    rm -r "$out"/OFF

It doesn't actually seem to be created on darwin, so the build now fails because we try to remove it:
```
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/share/doc/mysql/policy/apparmor/usr.sbin.mysqld.local
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/share/doc/mysql/policy/selinux
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/share/doc/mysql/policy/selinux/README
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/share/doc/mysql/policy/selinux/mariadb-server.te
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/share/doc/mysql/policy/selinux/mariadb-server.fc
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/share/doc/mysql/policy/selinux/mariadb.te
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/lib/pkgconfig/mariadb.pc
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/share/aclocal/mysql.m4
  -- Installing: /nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/share/doc/mysql/mysql.server
  rm: cannot remove '/nix/store/2f7mg8dm4xh7hk2vvvdadia7gwaa785f-mariadb-server-10.4.13/OFF': No such file or directory
cannot build derivation '/nix/store/zap5nxyb8kkdldla5hi9hyb4hn15f2gj-diesel-cli-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7jxmgixk4ax0jm07hvaqsb2r25fbd7sj-env.drv': 2 dependencies couldn't be built
[0 built (1 failed), 202 copied (2112.6 MiB), 572.0 MiB DL]
error: build of '/nix/store/7jxmgixk4ax0jm07hvaqsb2r25fbd7sj-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/90139
2 packages failed to build:
diesel-cli mysql
```
