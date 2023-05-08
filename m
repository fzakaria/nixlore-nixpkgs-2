From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] openrgb: fix location & amd i2c
Date: Mon, 08 May 2023 23:44:08 +0000
Message-ID: <229891.rc1187989852@nixpkgs.nixlore.dev>
In-Reply-To: <229891.r1417652773@nixpkgs.nixlore.dev>
References: <229891@nixpkgs.nixlore.dev> <229891.r1417652773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229891#discussion_r1187989852
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
> @@ -34,13 +34,13 @@ in {
> [...]
> +     ++ lib.optionals (cfg.motherboard == "amd") [ "i2c-piix4" ]
>       ++ lib.optionals (cfg.motherboard == "intel") [ "i2c-i801" ];
>  
>      systemd.services.openrgb = {
>        description = "OpenRGB server daemon";
>        wantedBy = [ "multi-user.target" ];
> -
> +      environment.XDG_CONFIG_HOME = "/var/lib/";

Just curious, does just setting `serviceConfig.WorkingDirectory = "/var/lib/OpenRGB"` work as well?
