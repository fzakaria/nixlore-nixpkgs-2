From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: module cleanup
Date: Wed, 22 Dec 2021 12:26:47 +0000
Message-ID: <151255.rc773849503@nixpkgs.nixlore.dev>
In-Reply-To: <151255.rc773846404@nixpkgs.nixlore.dev>
References: <151255@nixpkgs.nixlore.dev> <151255.rc773846404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151255#discussion_r773849503
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -310,8 +304,7 @@ in
>      services.mysql.settings.mysqld = mkMerge [
>        {
>          datadir = cfg.dataDir;
> -        bind-address = mkIf (cfg.bind != null) cfg.bind;
> -        port = cfg.port;
> +        port = 3306;

Good catch! Thanks.
