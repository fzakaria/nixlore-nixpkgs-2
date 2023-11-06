From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Mon, 06 Nov 2023 10:45:08 +0000
Message-ID: <228346.rc1383100292@nixpkgs.nixlore.dev>
In-Reply-To: <228346.patch.95582ade4c1c@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev> <228346.patch.95582ade4c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#discussion_r1383100292
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -43,6 +43,34 @@ with lib;
> [...]
> +        enable = mkDefault true;
> +        # We need to use our netboot initrd which contains a copy of the Nix store.
> +        initrd = "${config.system.build.netbootRamdisk}/${config.system.boot.loader.initrdFile}";
> +      };
> +      # We do not want to use the default filesystems.
> +      useDefaultFilesystems = mkDefault false;
> +      # Bump the default memory size as we are loading the whole initrd in RAM.
> +      memorySize = lib.mkDefault 1536;

[nit] This is the only `mkDefault` that has `lib.` prepended.
