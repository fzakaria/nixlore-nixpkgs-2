From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Sun, 01 Oct 2023 22:56:04 +0000
Message-ID: <258345.rc1342199074@nixpkgs.nixlore.dev>
In-Reply-To: <258345.patch.28ab2b278d78@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev> <258345.patch.28ab2b278d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#discussion_r1342199074
X-GitHub-Login: ElvishJerricco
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

Wait what? These shouldn't be enabled by default no matter what. They should be enabled (with `mkDefault`) when `networking.useDHCP` is true.
