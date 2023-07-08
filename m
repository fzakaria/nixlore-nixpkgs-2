From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sat, 08 Jul 2023 17:09:48 +0000
Message-ID: <231951.rc1257312930@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1245543231@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1245543231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1257312930
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -302,9 +379,37 @@ in {
> [...]
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        RuntimeDirectory = "fwupd-efi";
> +      };
> +      # Place the fwupd efi files in /run and sign them
> +      script = ''
> +        ln -sf ${config.services.fwupd.package.fwupd-efi}/libexec/fwupd/efi/fwupd*.efi /run/fwupd-efi/
> +        ${pkgs.sbsigntool}/bin/sbsign --key '${cfg.privateKeyFile}' --cert '${cfg.publicKeyFile}' /run/fwupd-efi/fwupd*.efi

How so? Wouldn't you need to exploit a small-time window to put a binary before the signature and after the link while having the right privileges to write in a root-owned `RuntimeDirectory` ?
