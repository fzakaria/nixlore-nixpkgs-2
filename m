From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sun, 26 Nov 2023 16:35:50 +0000
Message-ID: <257525.rc1405431020@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1405431020
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # Implementation of clevis unlocking for the supported filesystems are located directly in the respective modules.
> +
> +
> +    assertions = (attrValues (mapAttrs
> +      (device: _: {
> +        assertion = (any (fs: fs.device == device && (elem fs.fsType supportedFs)) config.system.build.fileSystems) || (hasAttr device config.boot.initrd.luks.devices);
> +        message = ''
> +          No filesystem or LUKS device with the name ${device} is declared in your configuration.'';

No, this should say also that the device may not have the supported FS: zfs or bcachefs.
