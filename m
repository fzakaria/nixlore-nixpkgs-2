From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sun, 29 Aug 2021 23:55:20 +0000
Message-ID: <120015.rc698090888@nixpkgs.nixlore.dev>
In-Reply-To: <120015.rc694670381@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.rc694670381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r698090888
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -454,7 +454,7 @@ in
>        {
>          symlink = "/etc/modules-load.d/nixos.conf";
>          object = pkgs.writeText "nixos.conf"
> -          (lib.concatStringsSep "\n" (config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernelModules));
> +          (lib.concatStringsSep "\n" config.boot.initrd.kernelModules);

No, including `availableKernelModules` was a mistake in my code in the first place. NixOS has never auto-loaded those; they're there for the kernel to request to be loaded if needed.
