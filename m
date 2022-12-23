From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prevent `self-deploy` infinite reboot loop
Date: Fri, 23 Dec 2022 20:00:27 +0000
Message-ID: <206096.rc1056628630@nixpkgs.nixlore.dev>
In-Reply-To: <206096.patch.c7f1bf41cdf1@nixpkgs.nixlore.dev>
References: <206096@nixpkgs.nixlore.dev> <206096.patch.c7f1bf41cdf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206096#discussion_r1056628630
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -168,7 +168,13 @@ in
>  
>          ${gitWithRepo} gc --prune=all
>  
> -        ${lib.optionalString (cfg.switchCommand == "boot") "systemctl reboot"}
> +        ${lib.optionalString (cfg.switchCommand == "boot")
> +          ''
> +          if [ "$(readlink /run/current-system)" != "$SYSTEM" ]; then

```suggestion
          if [[ /run/current-system -ef "$SYSTEM" ]]; then
```
