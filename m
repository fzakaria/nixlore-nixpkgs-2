From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Tue, 21 Nov 2023 08:02:18 +0000
Message-ID: <246897.rc1400160362@nixpkgs.nixlore.dev>
In-Reply-To: <246897.patch.4418de496f83@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev> <246897.patch.4418de496f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#discussion_r1400160362
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -40,33 +42,38 @@ let
> [...]
> -    ${checkedSystemdBootBuilder} "$@"
> -    ${cfg.extraInstallCommands}
> -  '';
> +  finalSystemdBootBuilder = let
> +    installDirs =
> +      if cfg.mirroredBoots != []
> +      then cfg.mirroredBoots
> +      else [efi.efiSysMountPoint];

My first thought was that mirroredBoots should be *additional* mountpoints, but seeing this I guess the implementation is *only these* mountpoints (the "main" ESP mountpoint gets ignored)? Am I the only one that find that surprising?
