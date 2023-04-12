From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 17:16:38 +0000
Message-ID: <169116.rc1164423982@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163342768@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163342768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164423982
X-GitHub-Login: gkleen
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

> I looked at [systemd/systemd#780 (comment)](https://github.com/systemd/systemd/issues/780#issuecomment-166148078), which suggests flushing has been implemented in networkd, and there's even possibilities to have it not touch certain interfaces (`CriticalInterface`)

@flokli reads to me like the discussion over there is about deconfiguring addresses when networkd *first takes possession* of an interface, not about any behaviour wrt. to shutdown.  
They don't seem to use the word “flush” in the same sense as it is used here.
