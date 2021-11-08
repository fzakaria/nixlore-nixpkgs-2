From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: workaround for race condition where wlan device disappears
Date: Mon, 08 Nov 2021 13:37:20 +0000
Message-ID: <141877.rc744730427@nixpkgs.nixlore.dev>
In-Reply-To: <141877.rc737769310@nixpkgs.nixlore.dev>
References: <141877@nixpkgs.nixlore.dev> <141877.rc737769310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141877#discussion_r744730427
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -1,12 +1,21 @@
> [...]
> +
>    cfg = config.networking.wireless.iwd;
>    ini = pkgs.formats.ini { };
> -  configFile = ini.generate "main.conf" cfg.settings;
> -in {
> +  defaults = {
> +    # without UseDefaultInterface, sometimes wlan0 simply goes AWOL with NetworkManager
> +    General.UseDefaultInterface = with config.networking.networkmanager; (enable && (wifi.backend == "iwd"));

Tested this part using `networking.wireless.iwd.settings.General.UseDefaultInterface = true;` and that works. The solution is explained [here](https://iwd.wiki.kernel.org/interface_lifecycle#interface_management_in_iwd) in more details and that might be useful to mention this in comments
