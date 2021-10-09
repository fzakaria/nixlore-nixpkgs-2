From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Sat, 09 Oct 2021 03:00:16 +0000
Message-ID: <124902.c939212437@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-939212437
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixos-option boot.initrd.luks.cryptoModules
...
Default:
[
  "aes"
  "aes_generic"
  "blowfish"
  "twofish"
  "serpent"
  "cbc"
  "xts"
  "lrw"
  "sha1"
  "sha256"
  "sha512"
  "af_alg"
  "algif_skcipher"
]
```

So by default `cbc`, `sha256`, and `aes` are already included.

Does adding `hmac`, `rng` and `encrypted_keys` to `boot.initrd.luks.cryptoModules` fix the issue?
You can test this by doing:
```
boot.initrd.luks.cryptoModules
    = lib.mkOptionDefault
      [
        "hmac"
        "rng"
        "encrypted_keys"
      ];
```

If this does work, the fix should be as simple as adding those three modules to the default list in https://github.com/NixOS/nixpkgs/blob/5735b5ebaafd2ee118430f298c43ab63bacf1cfa/nixos/modules/system/boot/luksroot.nix#L497-L508
