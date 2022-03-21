From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 22:14:59 +0000
Message-ID: <165151.rc831586443@nixpkgs.nixlore.dev>
In-Reply-To: <165151.patch.b391d98a7103@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.patch.b391d98a7103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831586443
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -92,26 +114,49 @@ in
> [...]
> +            flashDevice = cfg.settings."${mcu}".serial;
> +            firmwareConfig = cfg.firmware."${mcu}".firmwareConfig;
> +          })
> +          firmwares;
> +      in
> +      [ klipper-genconf ] ++ firmwareFlasher ++ attrValues firmwares;
>    };
>  }

Please don't reformat the files together with functional changes. It makes reviewing a PITA.
