From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce4: option to disable xfce4-screensaver
Date: Wed, 13 Apr 2022 11:37:13 +0000
Message-ID: <168196.rc849381824@nixpkgs.nixlore.dev>
In-Reply-To: <168196.rc849370026@nixpkgs.nixlore.dev>
References: <168196@nixpkgs.nixlore.dev> <168196.rc849370026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168196#discussion_r849381824
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
> @@ -169,6 +175,9 @@ in
>        xfce4-notifyd
>      ];
>  
> -    security.pam.services.xfce4-screensaver.unixAuth = true;
> +    security.pam.services.xfce4-screensaver.unixAuth = cfg.enableScreensaver;
> +
> +    # Enable screensaver by default if xfce is enabled
> +    services.xserver.desktopManager.xfce.enableScreensaver = mkDefault true;

But you don't need `mkForce`.

This is why it is named as `default`. Because you can overwrite it.
