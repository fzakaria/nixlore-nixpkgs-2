From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Mon, 02 Oct 2023 00:08:06 +0000
Message-ID: <258345.rc1342207026@nixpkgs.nixlore.dev>
In-Reply-To: <258345.rc1342199074@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev> <258345.rc1342199074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#discussion_r1342207026
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2724,9 +2724,13 @@ let
> [...]
> +
> +          Setting this option to false requires that a non-default network be configured and
> +          `linkConfig.RequiredForOnline` to be set on it, since otherwise systemd will never
> +          consider the system to be online.
>          '';
>          type = types.bool;
> -        default = false;
> +        default = true;

Hm, I can see this reducing any compatibility break.
