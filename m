From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Sun, 05 Nov 2023 15:35:16 +0000
Message-ID: <255675.rc1382597514@nixpkgs.nixlore.dev>
In-Reply-To: <255675.rc1365650058@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.rc1365650058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1382597514
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
> @@ -0,0 +1,96 @@
> [...]
> +        pkgs.dolphin-stylized
> +        libsForQt5.konsole # for terminal panel
> +      ] ++ cfg.extraPackages
> +      ++ cfg.stylePackages;
> +    };
> +
> +    # for mounting hard drives
> +    services.udisks2.enable = true;

`services.udisks2.enable` is generally enabled at the desktop environment root config file. Since this new option targets more bare bone DE like Sway and Hyprland, I think it is probably OK. In any case I have changed it to `mkDefault`.
