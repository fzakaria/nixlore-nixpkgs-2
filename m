From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce4: option to disable xfce4-screensaver
Date: Wed, 13 Apr 2022 11:22:23 +0000
Message-ID: <168196.rc849370026@nixpkgs.nixlore.dev>
In-Reply-To: <168196.patch.e76aa74c2824@nixpkgs.nixlore.dev>
References: <168196@nixpkgs.nixlore.dev> <168196.patch.e76aa74c2824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168196#discussion_r849370026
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

Why not set it directly on the `enableScreensaver` as the default value instead of doing it here?

Remember this only applies if the main module is also enabled.
