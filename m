From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clickhouse: add package option
Date: Fri, 10 Sep 2021 01:12:51 +0000
Message-ID: <137176.rc705824081@nixpkgs.nixlore.dev>
In-Reply-To: <137176.patch.427941d7377f@nixpkgs.nixlore.dev>
References: <137176@nixpkgs.nixlore.dev> <137176.patch.427941d7377f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137176#discussion_r705824081
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -13,6 +13,15 @@ with lib;
>  
>        enable = mkEnableOption "ClickHouse database server";
>  
> +      package = mkOption {
> +        default = pkgs.clickhouse;

in order for this to be used, you will need to replace the below instances of pkgs.clickhouse with `cfg.package`.
