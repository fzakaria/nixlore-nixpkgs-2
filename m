From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add `extraEntries` and `extraFiles` options
Date: Tue, 11 Jan 2022 17:28:26 +0000
Message-ID: <150408.rc782375144@nixpkgs.nixlore.dev>
In-Reply-To: <150408.patch.13903fef2de2@nixpkgs.nixlore.dev>
References: <150408@nixpkgs.nixlore.dev> <150408.patch.13903fef2de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150408#discussion_r782375144
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -29,6 +29,22 @@ let
>      inherit (efi) efiSysMountPoint canTouchEfiVariables;
>  
>      memtest86 = if cfg.memtest86.enable then pkgs.memtest86-efi else "";
> +
> +    netbootxyz = if cfg.netbootxyz.enable then pkgs.netbootxyz-efi else "";
> +
> +    copyExtraFiles = pkgs.writeShellScript "copy-extra-files" ''
> +      empty_file=$(mktemp)

nitpick if you're up to it: we've since learned about the `pkgs.emptyFile` trivial builder. might be better to use that, and solve the TMPDIR problem with the installer?

apart from that, LGTM
