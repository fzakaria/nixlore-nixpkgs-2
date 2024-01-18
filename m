From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Thu, 18 Jan 2024 19:42:05 +0000
Message-ID: <257525.rc1457905069@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1442702970@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1442702970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1457905069
X-GitHub-Login: ElvishJerricco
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

@rnhmjoj I don't *think* a TPM is required necessarily? I think the `.jwe` determines if a TPM is required.
