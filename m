From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 03:13:46 +0000
Message-ID: <119719.rc615518164@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615518164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +        ln -sf ${seafileConf} ${centralConfigDir}/seafile.conf
> +        if [ ! -d ${ccnetDir} ]; then
> +            mkdir -p ${ccnetDir}/{GroupMgr,misc,OrgMgr,PeerMgr}
> +            ${pkgs.sqlite}/bin/sqlite3 ${ccnetDir}/GroupMgr/groupmgr.db ".read ${pkgs.seafile-server}/share/seafile/sql/groupmgr.sql"
> +            ${pkgs.sqlite}/bin/sqlite3 ${ccnetDir}/misc/config.db ".read ${pkgs.seafile-server}/share/seafile/sql/config.sql"
> +            ${pkgs.sqlite}/bin/sqlite3 ${ccnetDir}/OrgMgr/orgmgr.db ".read ${pkgs.seafile-server}/share/seafile/sql/org.sql"
> +            ${pkgs.sqlite}/bin/sqlite3 ${ccnetDir}/PeerMgr/usermgr.db ".read ${pkgs.seafile-server}/share/seafile/sql/user.sql"
> +            ${pkgs.sqlite}/bin/sqlite3 ${dataDir}/seafile.db ".read ${pkgs.seafile-server}/share/seafile/sql/seafile.sql"

Maybe seafile-server should be overwritable.
