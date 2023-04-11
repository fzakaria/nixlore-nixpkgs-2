From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 21:15:48 +0000
Message-ID: <169116.rc1163342768@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163342768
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

Can you link to the docs describing this should be flushed like this? I'm also surprised we need to manually parse the output and networkctl down individually - is there no command to do this better? Also, what about network mounts set up during initrd?
