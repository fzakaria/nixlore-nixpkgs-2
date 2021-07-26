From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tt-rss: 2021-01-29 -> 2021-06-23 and modules/tt-rss: updated config.php creation
Date: Mon, 26 Jul 2021 18:32:23 +0000
Message-ID: <128141.rc676847472@nixpkgs.nixlore.dev>
In-Reply-To: <128141.patch.256af6b7422e@nixpkgs.nixlore.dev>
References: <128141@nixpkgs.nixlore.dev> <128141.patch.256af6b7422e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128141#discussion_r676847472
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -564,9 +566,14 @@ let
> [...]
>      ];
>  
> -    systemd.services.tt-rss =
> -      {
> +    systemd.services = {
> +      phpfpm-tt-rss = mkIf (cfg.pool == "${poolName}") {
> +        restartTriggers = [
> +          cfg.root

`restartTriggers` only works with store paths. (In reality, restart triggers only trigger a restart when their stringified constant changes). 

So I suggest `restartTriggers  = [ tt-rss-config tt-rss ];`
