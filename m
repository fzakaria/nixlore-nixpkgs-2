From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 17:25:50 +0000
Message-ID: <169116.rc1164433940@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1164365999@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1164365999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164433940
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -3111,8 +3090,38 @@ in
> [...]
> +      systemd.services.systemd-networkd = {
> +        wantedBy = [ "multi-user.target" ];
> +        restartTriggers = map (x: x.source) (attrValues unitFiles) ++ [
> +          config.environment.etc."systemd/networkd.conf".source
> +        ];
> +      };
> +
> +      systemd.services.systemd-networkd.aliases = [ "dbus-org.freedesktop.network1.service" ];

Oh, I guess that's just a byproduct of organically evolving this over a year :P I should move that.
