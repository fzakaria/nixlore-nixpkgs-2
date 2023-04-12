From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 17:10:52 +0000
Message-ID: <169116.rc1164418313@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163342768@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163342768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164418313
X-GitHub-Login: ElvishJerricco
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

> Documentation about why we need to do the manual flushing in first place ;-)

Well it doesn't do it on its own. From `man systemd-networkd`:

> When systemd-networkd exits, it generally leaves existing network devices and configuration intact. This makes it possible to transition from the initrd and to restart the service without breaking connectivity.

I can add a comment referencing this.
