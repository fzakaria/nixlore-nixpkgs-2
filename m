From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: Add systemd stage 1 support
Date: Tue, 12 Apr 2022 13:45:42 +0000
Message-ID: <167349.rc848456538@nixpkgs.nixlore.dev>
In-Reply-To: <167349.rc847052167@nixpkgs.nixlore.dev>
References: <167349@nixpkgs.nixlore.dev> <167349.rc847052167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167349#discussion_r848456538
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -298,16 +334,54 @@ in
> [...]
> +      "systemd-udevd.service"
> +      "systemd-udev-settle.service"
> +      "systemd-udev-trigger.service"
> +    ];
> +    boot.initrd.systemd.storePaths = [
> +      "${config.boot.initrd.systemd.package}/lib/systemd/systemd-udevd"
> +      "${config.boot.initrd.systemd.package}/lib/udev"
> +    ] ++ map toString config.boot.initrd.services.udev.binPackages;

usually the binaries require more files than just the binary in the initrd; so this is  'safer' to do I suppose than to blindly append `/bin`; for a slightly larger initrd. Is that correct @dasJ ?
