From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 16:21:26 +0000
Message-ID: <169116.rc1164365999@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164365999
X-GitHub-Login: lilyinstarlight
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

Was there a reason this `aliases` was moved out of the attrset right above it? I mean it should work either way I think, but wasn't sure if there was some motivation to do this
