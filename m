From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Limit files to the bare necessities
Date: Mon, 04 Apr 2022 16:35:00 +0000
Message-ID: <167167.rc841937358@nixpkgs.nixlore.dev>
In-Reply-To: <167167.rc841934948@nixpkgs.nixlore.dev>
References: <167167@nixpkgs.nixlore.dev> <167167.rc841934948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167167#discussion_r841937358
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -366,12 +366,28 @@ in {
> [...]
> +        "${cfg.package}/lib/systemd/systemd-sulogin-shell"
> +        "${cfg.package}/lib/systemd/systemd-sysctl"
> +        "${cfg.package}/lib/systemd/systemd-udevd"
> +        "${cfg.package}/lib/systemd/systemd-vconsole-setup"
> +
> +        # additional systemd directories
> +        "${cfg.package}/lib/systemd/system-generators"
> +        "${cfg.package}/lib/udev"

I don't think it makes a lot of sense here since we probably want to ship the entire hwdb and all udev rules anyway.
