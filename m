From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add `extraEntries` and `extraFiles` options
Date: Tue, 11 Jan 2022 20:48:25 +0000
Message-ID: <150408.rc782514033@nixpkgs.nixlore.dev>
In-Reply-To: <150408.rc782375144@nixpkgs.nixlore.dev>
References: <150408@nixpkgs.nixlore.dev> <150408.rc782375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150408#discussion_r782514033
X-GitHub-Login: Enzime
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

https://github.com/NixOS/nixpkgs/blob/1783cfde53a58b1fa38449e47f45dd65091de7ae/nixos/modules/installer/tools/nixos-enter.sh#L103-L104

I think the `TMPDIR` needs to be fixed irrespective of whether this PR uses it or not, as the `nixos-enter` script creates `/tmp` but then won't even use it if `TMPDIR` is set.

My current preference is to keep `mktemp` to dogfood the `nixos-enter` command :)
