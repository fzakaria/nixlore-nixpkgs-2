From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Fri, 11 Jun 2021 08:20:01 +0000
Message-ID: <124902.c859380281@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-859380281
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the switch to 21.05 and that also went fine:

```
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.git.60cce7e5e1f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
```

I don't have time to fiddle with rebuilds right now, but I have a few more modules in my config. You can try adding some of them and see if that helps. :)

```nix
boot.initrd.availableKernelModules = [ "ohci_pci" "ehci_pci" "pata_amd" "ahci" "usb_storage" "sd_mod" "sr_mod" ] ++ [ "dm_integrity" "dm_mod" "dm_crypt" "cryptd" "input_leds" ];
boot.initrd.luks.cryptoModules = [ "aes" "aes_generic" "cbc" "xts" "sha256" "sha512" "af_alg" "algif_skcipher"  ] ++ [ "chacha20" "chacha20poly1305" "poly1305" "poly1305_x86_64" ]; 
```
