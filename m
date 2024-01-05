From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Fri, 05 Jan 2024 10:38:30 +0000
Message-ID: <257525.rc1442723732@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1442702970@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1442702970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1442723732
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1081,6 +1096,35 @@ in
> [...]
> +          (name: _: nameValuePair "cryptsetup-clevis-${name}" {
> +            wantedBy = [ "systemd-cryptsetup@${utils.escapeSystemdPath name}.service" ];
> +            before = [
> +              "systemd-cryptsetup@${utils.escapeSystemdPath name}.service"
> +              "initrd-switch-root.target"
> +              "shutdown.target"
> +            ];
> +            wants = [ "systemd-udev-settle.service" ] ++ optional clevis.useTang "network-online.target";

It [seems](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=fdc915f7f71939ad5a3dda3389b8d2d7a7c5ee66) TPM2 devices get linked to /dev/tpmrm<n>, so you should probably add a `Wants=dev-tpmrm0.device` dependency.

I don't know if systemd handles TPMs devices by default, though. If not you'll also have to add a `TAG+=systemd` rule on those devices.
