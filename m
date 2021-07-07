From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Wed, 07 Jul 2021 16:14:41 +0000
Message-ID: <124902.c875738308@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-875738308
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LUKS2 stores encryption keys in the Kernel keyring. Encrypted keys became available with dm-crypt 1.21.0 and kernel 5.8, see https://gitlab.com/cryptsetup/cryptsetup/-/wikis/DMCrypt
So the issue may appear for any upgrade from kernel < 5.8 to 5.8 or higher.

Having
```
boot.initrd.availableKernelModules = [ dm_crypt ]
```
in the system config should select the ENCRYPTED_KEYS module as a dependency and have (almost) the same effect as the `boot.kernelPatches` statement above (with hopefully less rebuilding).
