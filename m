From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 18 Apr 2022 12:40:34 +0000
Message-ID: <169116.rc852090895@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc851965833@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc851965833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r852090895
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1941,13 +1928,7 @@ in
> [...]
> -      systemd.services.systemd-networkd = {
> -        wantedBy = [ "multi-user.target" ];
> -        aliases = [ "dbus-org.freedesktop.network1.service" ];
> -        restartTriggers = map (x: x.source) (attrValues unitFiles) ++ [
> -          config.environment.etc."systemd/networkd.conf".source
> -        ];
> -      };
> +      systemd.services.systemd-networkd.aliases = [ "dbus-org.freedesktop.network1.service" ];

I was trying to leave as much code in common as the stage 1 systemd options currently support. No rhyme or reason for this in particular to be in stage 1.
