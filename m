From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Wed, 23 Mar 2022 12:44:43 +0000
Message-ID: <164943.rc833218831@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r833218831
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,379 @@
> [...]
> +            [Manager]
> +            DefaultEnvironment=PATH=/bin:/sbin
> +          '';
> +          symlink = "/etc/systemd/system.conf";
> +        }
> +
> +        # TODO: Not sure why this needs to be here for the recovery shell to work
> +        { object = "${pkgs.glibc}/lib/libnss_files.so"; }

This NSS module looks up usernames/groups from `/etc/groups` / `/etc/passwd`.
