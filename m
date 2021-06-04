From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: autostart with xserver
Date: Fri, 04 Jun 2021 07:52:54 +0000
Message-ID: <125303.rc645367345@nixpkgs.nixlore.dev>
In-Reply-To: <125303.patch.195b26b95e2a@nixpkgs.nixlore.dev>
References: <125303@nixpkgs.nixlore.dev> <125303.patch.195b26b95e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125303#discussion_r645367345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -29,5 +29,7 @@ in
>          QT_IM_MODULE = "fcitx";
>          XMODIFIERS = "@im=fcitx";
>        };
> +
> +      services.xserver.displayManager.sessionCommands = "${fcitx5Package}/bin/fcitx5 -d";

Shouldn't this be rather a systemd service?
