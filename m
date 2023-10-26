From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Thu, 26 Oct 2023 15:07:25 +0000
Message-ID: <257525.rc1373332913@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1370552261@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1370552261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1373332913
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1081,6 +1096,39 @@ in
> [...]
> +            before = [
> +              "systemd-cryptsetup@${name}.service"
> +              "initrd-switch-root.target"
> +              "shutdown.target"
> +            ];
> +            wants = [ "systemd-udev-settle.service" "network-online.target" ];
> +            after = [
> +              "systemd-udev-settle.service"

Actually, this was useful to wait for the TPM to be available. I'll put it back for now, but if you know of a better synchronization point for that I'd be interested.
