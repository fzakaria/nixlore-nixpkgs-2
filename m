From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Sat, 07 Jan 2023 16:23:52 +0000
Message-ID: <209506.rc1064021417@nixpkgs.nixlore.dev>
In-Reply-To: <209506.patch.1293f046b500@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev> <209506.patch.1293f046b500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#discussion_r1064021417
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -77,20 +77,22 @@ let
> [...]
> +        # time synchronisation. This also applies to openntpd.
> +        ${optionalString config.services.ntp.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart ntpd.service || true"}
> +        ${optionalString config.services.openntpd.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart openntpd.service || true"}
> +        ${optionalString config.services.chrony.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart chronyd.service || true"}
>        fi
> -
> +    ''}
> +    ${optionalString (cfg.runHook != "") ''

Not really needed, inserting an empty string doesn't hurt.
