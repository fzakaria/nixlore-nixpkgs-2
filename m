From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add `extraEntries` and `extraFiles` options
Date: Sat, 18 Dec 2021 14:36:02 +0000
Message-ID: <150408.rc771831551@nixpkgs.nixlore.dev>
In-Reply-To: <150408.patch.13903fef2de2@nixpkgs.nixlore.dev>
References: <150408@nixpkgs.nixlore.dev> <150408.patch.13903fef2de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150408#discussion_r771831551
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -29,6 +29,22 @@ let
> [...]
> +
> +    netbootxyz = if cfg.netbootxyz.enable then pkgs.netbootxyz-efi else "";
> +
> +    copyExtraFiles = pkgs.writeShellScript "copy-extra-files" ''
> +      empty_file=$(mktemp)
> +
> +      ${concatStrings (mapAttrsToList (n: v: ''
> +        ${pkgs.coreutils}/bin/install -Dp "${v}" "${efi.efiSysMountPoint}/${n}"

unlikely to cause an error in practice, but one more nit:
```suggestion
        ${pkgs.coreutils}/bin/install -Dp "${v}" "${efi.efiSysMountPoint}"/${escapeShellArg n}
```
also for the others.
