From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sun, 16 Apr 2023 20:25:49 +0000
Message-ID: <169116.rc1168015358@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163342768@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163342768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1168015358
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

I'd have assumed renaming happens by `.link` units (parsed by udev), way before stage2 needs to do it. See also 355c58e485e76a4b91bb4613ee2a3e1bae809d28.

What's it that you can't express with `.link` files? Maybe it could become part of the description, so it's more understandable where this is necessary.

In any case, as this flushing is disabled by default, and opt-in, it's fine now IMHO.
