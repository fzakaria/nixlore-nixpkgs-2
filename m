From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: allow splitting entries to xbootldr part
Date: Sat, 30 Sep 2023 17:37:53 +0000
Message-ID: <226692.rc1341990766@nixpkgs.nixlore.dev>
In-Reply-To: <226692.patch.035eeaad11f4@nixpkgs.nixlore.dev>
References: <226692@nixpkgs.nixlore.dev> <226692.patch.035eeaad11f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226692#discussion_r1341990766
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -81,7 +81,7 @@ def copy_from_profile(profile: Optional[str], generation: int, specialisation: O
>      store_dir = os.path.basename(os.path.dirname(store_file_path))
>      efi_file_path = "/efi/nixos/%s-%s.efi" % (store_dir, suffix)
>      if not dry_run:
> -        copy_if_not_exists(store_file_path, "@efiSysMountPoint@%s" % (efi_file_path))
> +        copy_if_not_exists(store_file_path, "@entriesMountPoint@%s" % (efi_file_path))

s/entriesMountPoint/xbootMountPoint/ everywhere no?
