From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Mon, 27 Mar 2023 00:22:01 +0000
Message-ID: <209506.rc1148682038@nixpkgs.nixlore.dev>
In-Reply-To: <209506.patch.1293f046b500@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev> <209506.patch.1293f046b500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#discussion_r1148682038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -86,20 +88,21 @@ let
> [...]
> -          /run/current-system/systemd/bin/systemctl try-reload-or-restart ntpd.service openntpd.service chronyd.service || true
> +        # Restart ntpd. We need to restart it to make sure that it will actually do something:
> +        # if ntpd cannot resolve the server hostnames in its config file, then it will never do
> +        # anything ever again ("couldn't resolve ..., giving up on it"), so we silently lose
> +        # time synchronisation. This also applies to openntpd.
> +        ${optionalString config.services.ntp.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart ntpd.service || true"}
> +        ${optionalString config.services.openntpd.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart openntpd.service || true"}
> +        ${optionalString config.services.chrony.enable "/run/current-system/systemd/bin/systemctl try-reload-or-restart chronyd.service || true"}

Are we sure this applies to chrony,too?
