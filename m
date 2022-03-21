From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 14:36:13 +0000
Message-ID: <164943.rc831179410@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r831179410
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,366 @@
> [...]
> +    inherit (cfg) packages package;
> +  };
> +
> +  fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
> +
> +  fstab = pkgs.writeText "fstab" (lib.concatMapStringsSep "\n"
> +    ({ fsType, mountPoint, device, options, autoFormat, autoResize, ... }@fs: let
> +        # TODO: We should use this in stage 2 as well

Maybe convert this to an issue because I find it unlinkely for somebody to look here when modifying stage 2
