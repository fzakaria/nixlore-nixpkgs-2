From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-install: remove root requirement for bind mount
Date: Fri, 20 Jan 2023 02:41:27 +0000
Message-ID: <211295.c1397857851@nixpkgs.nixlore.dev>
In-Reply-To: <211295@nixpkgs.nixlore.dev>
References: <211295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211295#issuecomment-1397857851
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I included a fix for systemd-boot, identical to that for grub and re-reverted the relative paths changed.
I tested with:
```
nix build -f nixos/tests/installer.nix simple simpleUefiGrub simpleUefiGrubSpecialisation simpleUefiSystemdBoot
nix build -f nixos/tests/installer.nix encryptedFSWithKeyfile fullDiskEncryption luksroot
nix build -f nixos/tests/initrd-secrets.nix 
nix build -f nixos/release-combined.nix nixos.amazonImage.x86_64-linux
```
