From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: workaround for race condition where wlan device disappears
Date: Wed, 27 Oct 2021 19:12:28 +0000
Message-ID: <141877.rc737769310@nixpkgs.nixlore.dev>
In-Reply-To: <141877.patch.9beb2e972f26@nixpkgs.nixlore.dev>
References: <141877@nixpkgs.nixlore.dev> <141877.patch.9beb2e972f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141877#discussion_r737769310
X-GitHub-Login: Mic92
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

After applying this option my wifi interface disappeared. Is this normal?
I brought it back using: ` sudo rmmod iwlmvm &&  sudo modprobe iwlmvm`.
