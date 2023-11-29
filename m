From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Wed, 29 Nov 2023 17:39:18 +0000
Message-ID: <257525.rc1409653486@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1409653486
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1081,6 +1096,35 @@ in
>      boot.initrd.preLVMCommands = mkIf (!config.boot.initrd.systemd.enable) (commonFunctions + preCommands + concatStrings (mapAttrsToList openCommand preLVM) + postCommands);
>      boot.initrd.postDeviceCommands = mkIf (!config.boot.initrd.systemd.enable) (commonFunctions + preCommands + concatStrings (mapAttrsToList openCommand postLVM) + postCommands);
>  
> +    boot.initrd.systemd.services = let devicesWithClevis = filterAttrs (device: _: (hasAttr device clevis.devices)) luks.devices; in

One way you could address @RaitoBezarius's [comment](https://github.com/NixOS/nixpkgs/pull/257525/files#r1405431669) would be to make a service per device, and wed it to the [systemd.device](https://www.freedesktop.org/software/systemd/man/latest/systemd.device.html) showing up. I think that's pretty clean, and it's a 1:1 map to the code in [nixos/modules/system/boot/luksroot.nix](https://github.com/NixOS/nixpkgs/pull/257525/files#diff-0e36ad76d4195902c9910dea27b7bcfcf390a5af1c811c920a11dea6db668429)
