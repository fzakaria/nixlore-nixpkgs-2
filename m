From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add a few extra things by default
Date: Wed, 01 Jun 2022 15:22:46 +0000
Message-ID: <175738.rc886938894@nixpkgs.nixlore.dev>
In-Reply-To: <175738.rc886934092@nixpkgs.nixlore.dev>
References: <175738@nixpkgs.nixlore.dev> <175738.rc886934092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175738#discussion_r886938894
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -387,9 +388,10 @@ in
>        services.accounts-daemon.enable = true;
>        # when changing an account picture the accounts-daemon reads a temporary file containing the image which systemsettings5 may place under /tmp
>        systemd.services.accounts-daemon.serviceConfig.PrivateTmp = false;
> +      services.power-profiles-daemon.enable = mkDefault true;
> +      services.system-config-printer.enable = mkIf config.services.printing.enable (mkDefault true);
>        services.udisks2.enable = true;
>        services.upower.enable = config.powerManagement.enable;
> -      services.system-config-printer.enable = mkIf config.services.printing.enable (mkDefault true);

Alphabetical order™.
(I can move it back if you think it's better to do it.)
