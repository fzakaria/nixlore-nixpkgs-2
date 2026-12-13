From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] frigate: add hailo8l support
Date: Sun, 13 Dec 2026 22:51:21 +0000
Message-ID: <591153.rc4906686180@nixpkgs.nixlore.dev>
In-Reply-To: <591153.patch.bbf144055492@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev> <591153.patch.bbf144055492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153#discussion_r4906686180
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -736,6 +737,9 @@ in
>        pcie.enable = mkDefault withCoralPCI;
>      };
>  
> +    boot.extraModulePackages = lib.optionals withHailo8l [ config.boot.kernelPackages.hailo8 ];
> +    hardware.firmware = lib.optionals withHailo8l [ pkgs.hailo8-firmware ];
> +

Create a `hardware.hailo8l` module instead, similar to the coral module, and enable it here.
