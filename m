From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: Add systemd stage 1 support
Date: Mon, 11 Apr 2022 08:06:27 +0000
Message-ID: <167349.rc847052167@nixpkgs.nixlore.dev>
In-Reply-To: <167349.patch.7024b4e5e369@nixpkgs.nixlore.dev>
References: <167349@nixpkgs.nixlore.dev> <167349.patch.7024b4e5e369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167349#discussion_r847052167
X-GitHub-Login: ElvishJerricco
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

Shouldn't this append `"/bin"` to the packages?
