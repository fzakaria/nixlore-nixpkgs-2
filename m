From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Fri, 05 Jan 2024 10:29:26 +0000
Message-ID: <257525.rc1442716197@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1442702970@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1442702970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1442716197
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

If you know the exact device path (say under /dev/ or /sys) in advance you can add a dependency on a device unit (see `systemd.device(5)`). Otherwise you could listen for the specific udev events using `udevadm monitor -s <subsystem>/<devicetype>` in you script. There's an example [here](https://github.com/NixOS/nixpkgs/blob/1be0f6fd4d473783332b8ce7fd00188b25640343/nixos/modules/services/networking/wpa_supplicant.nix#L146).
