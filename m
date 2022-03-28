From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 28 Mar 2022 19:39:03 +0000
Message-ID: <164943.rc836783252@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc836734169@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc836734169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r836783252
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,376 @@
> [...]
> +            [Manager]
> +            DefaultEnvironment=PATH=/bin:/sbin
> +          '';
> +          symlink = "/etc/systemd/system.conf";
> +        }
> +
> +        { object = config.environment.etc.os-release.source; symlink = "/etc/initrd-release"; }
> +        { object = config.environment.etc.os-release.source; symlink = "/etc/os-release"; }

@dasJ Without `os-release` we get `Welcome to Linux!` for the greeting instead of `Welcome to NixOS 22.05 (Quokka)!` Not a big deal, but it's kind of nice.
