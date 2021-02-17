From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: properly configure mariadb for galera recovery
Date: Wed, 17 Feb 2021 20:36:23 +0000
Message-ID: <113487.rc577925952@nixpkgs.nixlore.dev>
In-Reply-To: <113487.patch.4b9262786d76@nixpkgs.nixlore.dev>
References: <113487@nixpkgs.nixlore.dev> <113487.patch.4b9262786d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113487#discussion_r577925952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -375,6 +375,18 @@ in
>            fi
>          '';
>  
> +        script = ''
> +          # https://mariadb.com/kb/en/getting-started-with-mariadb-galera-cluster/#systemd-and-galera-recovery
> +          if test -n "''${_WSREP_START_POSITION}"; then
> +            if test -e "${cfg.package}/bin/galera_recovery"; then
> +              VAR=`cd ${cfg.package}/bin/..; ${cfg.package}/bin/galera_recovery`; [ $? -eq 0 ] && export _WSREP_START_POSITION=$VAR || exit 1

```suggestion
              VAR=$(cd ${cfg.package}/bin/..; ${cfg.package}/bin/galera_recovery); [[ $? -eq 0 ]] && export _WSREP_START_POSITION=$VAR || exit 1
```
