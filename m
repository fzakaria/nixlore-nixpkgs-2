From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Wed, 07 Jul 2021 21:31:29 +0000
Message-ID: <124902.c875948485@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-875948485
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely _not_ an upstream bug, as there are many scenarios where dm-crypt can be used without encrypted keys (e.g. anything using cryptsetup with LUKS1 only).
Here I have 
```
$ zgrep ENCRYPTED /proc/config.gz 
CONFIG_ENCRYPTED_KEYS=m
```

so something seems to pull in that dependency. Meanwhile it might be a good idea to list `encrypted_keys` in `luksroot.nix`.
