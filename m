From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Thu, 08 Jul 2021 02:59:25 +0000
Message-ID: <124902.c876082375@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-876082375
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I am not sure why I am running into this then, since I am using LUKS1. I think everyone that has a full disk encryption setup on NixOS is using LUKS1, since decrypting LUKS2 partitions via GRUB has not been added yet.
```
$ sudo cryptsetup luksDump /dev/sda1 | grep 'Version'
Version:        1
```

I agree about it being a good idea to add `encrypted_keys` to the list, but for me to do that I still need to set `CONFIG_ENCRYPTED_KEYS` to yes or a module. I mentioned before when I checked, the kernel config reported back that it did not have it set, so I wonder if you are perhaps using a custom kernel?

If you are, then I was thinking of making a PR to add `ENCRYPTED_KEYS = whenAtLeast "5.8" module;` in `pkgs/os-specific/linux/kernel/common-config.nix` along side adding your idea.
