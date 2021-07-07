From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Wed, 07 Jul 2021 21:17:10 +0000
Message-ID: <124902.c875939502@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-875939502
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `luksroot.nix` that seems to already happen:
https://github.com/NixOS/nixpkgs/blob/3a52368bc45611e4bb6631378b326451eb3dce1d/nixos/modules/system/boot/luksroot.nix#L864-L868

I did some digging and it seems, `CONFIG_DM_CRYPT` treats `CONFIG_ENCRYPTED_KEYS` as an optional dependency or at least allows it to be disabled.
https://github.com/torvalds/linux/blob/440462198d9c45e48f2d8d9b18c5702d92282f46/drivers/md/Kconfig#L269-L288

I cannot find anything in nixpkgs that instructs `dm_crypt` to enable `encrypted_keys`. It feels like an upstream bug allowing `CONFIG_DM_CRYPT` without `CONFIG_ENCRYPTED_KEYS` if the functionality is broken without it but I am not sure.
