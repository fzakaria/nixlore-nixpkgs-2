From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Fri, 11 Feb 2022 11:26:26 +0000
Message-ID: <159187.rc804565014@nixpkgs.nixlore.dev>
In-Reply-To: <159187.patch.c7618fbd9b87@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.patch.c7618fbd9b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r804565014
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -988,5 +988,16 @@ in
>        nginx.gid = config.ids.gids.nginx;
>      };
>  
> +    services.logrotate.paths."/var/log/nginx/*.log" = {

```suggestion
    services.logrotate.paths."/var/log/nginx/*.log" = lib.mapAttrs (_: mkDefault) {
```
