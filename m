From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-systemd: fix DHCP setting
Date: Sat, 14 Oct 2023 13:01:33 +0000
Message-ID: <259619.rc1359374245@nixpkgs.nixlore.dev>
In-Reply-To: <259619.patch.c4228b6c8f66@nixpkgs.nixlore.dev>
References: <259619@nixpkgs.nixlore.dev> <259619.patch.c4228b6c8f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259619#discussion_r1359374245
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -190,9 +190,11 @@ let
> [...]
>          default = null;
>          description = lib.mdDoc ''
> -          Whether this interface should be configured with dhcp.
> -          Null implies the old behavior which depends on whether ip addresses
> -          are specified or not.
> +          Whether this interface should be configured with DHCP. Overrides the
> +          default set by {option}`networking.useDHCP`. If `null` (the default),
> +          DHCP is enabled if the interface has any IPv4 addresses configured

I think that's the exact opposite of what's intended?

I think "DHCP is enabled if the interface __doesn't__ have any IPv4 addresses configured" is what you mean.
