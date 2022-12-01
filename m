From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: add support for dynamic zone updates
Date: Thu, 01 Dec 2022 16:33:52 +0000
Message-ID: <125733.rc1037332653@nixpkgs.nixlore.dev>
In-Reply-To: <125733.patch.a5867939a29c@nixpkgs.nixlore.dev>
References: <125733@nixpkgs.nixlore.dev> <125733.patch.a5867939a29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125733#discussion_r1037332653
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -86,12 +92,19 @@ let
> [...]
> +                ${optionalString allowUpdates "allow-update { key rndc-key; };"}
>                  ${extraConfig}
>                };
>              '')
>            (attrValues cfg.zones) }
>      '';
>  
> +    copyUpdateableZones = optionalString ((length updateableZones) > 0) ''

When a zone is removed from the list of update-able zones, then its data file in /var/db/bind won't be, which results in dead files.
