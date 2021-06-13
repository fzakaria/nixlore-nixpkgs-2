From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Sun, 13 Jun 2021 19:52:57 +0000
Message-ID: <124902.c860261794@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-860261794
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened to me when upgrading from 5.11 to 5.12. Seeing the reported kernel versions people are hitting this issue on makes me think it is not an issue of a specific kernel version but an issue that occurs when upgrading the kernel on anything after version 5.4.

Regardless, fixing this issue for me was related to setting, `CONFIG_ENCRYPTED_KEYS=y`. I wish I could explain why this works but I do not really understand why. All I know is the error message originates from the module but when checking `zgrep ENCRYPTED_KEYS /proc/config.gz` on 5.11 I discovered, `# CONFIG_ENCRYPTED_KEYS is not set`.

If someone wants to test this, the following should work:
```nix
boot.kernelPatches = [ {
        name = "lvm-luks-workaround-config";
        patch = null;
        extraConfig = ''
                ENCRYPTED_KEYS y
        '';
} ];
```
