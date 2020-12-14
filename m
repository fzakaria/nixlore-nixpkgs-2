From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: fix failure with no interfaces
Date: Mon, 14 Dec 2020 17:04:05 +0000
Message-ID: <104722.rc542550069@nixpkgs.nixlore.dev>
In-Reply-To: <104722.patch.8f177612b140@nixpkgs.nixlore.dev>
References: <104722@nixpkgs.nixlore.dev> <104722.patch.8f177612b140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104722#discussion_r542550069
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -261,7 +266,7 @@ in {
>  
>      # Restart wpa_supplicant when a wlan device appears or disappears.
>      services.udev.extraRules = ''
> -      ACTION=="add|remove", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", RUN+="/run/current-system/systemd/bin/systemctl try-restart wpa_supplicant.service"
> +      ACTION=="add|remove", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", RUN+="/run/current-system/systemd/bin/systemctl restart wpa_supplicant.service"

Makes sense according to:

https://www.freedesktop.org/software/systemd/man/systemctl.html#try-restart%20PATTERN%E2%80%A6
