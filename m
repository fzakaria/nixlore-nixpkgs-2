From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zabbixWeb: include DOUBLE_IEEE754 directive
Date: Fri, 18 Dec 2020 17:55:04 +0000
Message-ID: <107064.rc545994496@nixpkgs.nixlore.dev>
In-Reply-To: <107064.patch.0a20166ca199@nixpkgs.nixlore.dev>
References: <107064@nixpkgs.nixlore.dev> <107064.patch.0a20166ca199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107064#discussion_r545994496
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
> @@ -143,13 +145,25 @@ in
> [...]
>      };
>    };
> 
>    # implementation
> 
>    config = mkIf cfg.enable {
> 
> +    services.zabbixWeb.extraConfig = optionalString ((config.system.stateVersion "20.09") && (versionAtLeast cfg.package.version "5.0.0")) ''

It looks like an operator is missing
```suggestion
    services.zabbixWeb.extraConfig = optionalString ((versionAtLeast config.system.stateVersion "20.09") && (versionAtLeast cfg.package.version "5.0.0")) ''
```
