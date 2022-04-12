From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: Add systemd stage 1 support
Date: Tue, 12 Apr 2022 16:13:24 +0000
Message-ID: <167349.rc848623317@nixpkgs.nixlore.dev>
In-Reply-To: <167349.rc847052167@nixpkgs.nixlore.dev>
References: <167349@nixpkgs.nixlore.dev> <167349.rc847052167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167349#discussion_r848623317
X-GitHub-Login: dasJ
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

It's safer but I don't know if it may be worth it to only add the binaries. There is so much stuff like man pages we don't need
