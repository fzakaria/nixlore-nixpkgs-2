From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sun, 16 Apr 2023 07:00:53 +0000
Message-ID: <169116.rc1167743204@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163342768@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163342768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1167743204
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -3181,6 +3181,29 @@ let
> [...]
> +        before = ["shutdown.target" "initrd-switch-root.target"];
> +        conflicts = ["shutdown.target" "initrd-switch-root.target"];
> +        unitConfig.DefaultDependencies = false;
> +        serviceConfig = {
> +          # This service does nothing when starting, but brings down
> +          # interfaces when switching root. This is the easiest way to
> +          # ensure proper ordering while stopping
> +          Type = "oneshot";

Sorry, i still dont understand why it's desirable to flush, and why this is on by default.

If i use network in initrd, I'd expect systemd-networkd in initrd config to be semi-compatible with the one on my real system, so i don't quite understand what we gain from flushing all addresses, and this is not very obvious from reading the option description. What's the actual breakage for a "default user" (probably doing DHCP on all wired interfaces) if this is left on?

Also note this only brings interfaces down (and maybe removes addresses or links)? It doesn't delete stacked interfaces like vlans or bonds.
