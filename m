From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tt-rss: 2021-01-29 -> 2021-06-23 and modules/tt-rss: updated config.php creation
Date: Sat, 31 Jul 2021 11:49:49 +0000
Message-ID: <128141.rc680349744@nixpkgs.nixlore.dev>
In-Reply-To: <128141.patch.256af6b7422e@nixpkgs.nixlore.dev>
References: <128141@nixpkgs.nixlore.dev> <128141.patch.256af6b7422e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128141#discussion_r680349744
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -564,9 +566,12 @@ let
>        "Z '${cfg.root}' 0755 ${cfg.user} tt_rss - -"
>      ];
>  
> -    systemd.services.tt-rss =
> -      {
> +    systemd.services = {
> +      phpfpm-tt-rss = mkIf (cfg.pool == "${poolName}") {
> +        restartTriggers = [ tt-rss-config tt-rss ];

```suggestion
        restartTriggers = [ tt-rss-config pkgs.tt-rss ];
```
sorry for the misleading review
