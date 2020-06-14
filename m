From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stage-1: initialRamdiskSecretAppender does not respect boot.initrd.compressor
Date: Sun, 14 Jun 2020 14:29:44 +0000
Message-ID: <90352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90352
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It assumes the compressor is always gzip.
https://github.com/NixOS/nixpkgs/blob/c6c5c927ec48ec4c3fedaafc50bb9234abbe2039/nixos/modules/system/boot/stage-1.nix#L377

**To Reproduce**
1.
```
boot.initrd.compressor = "${pkgs.lzop}/bin/lzop -9";
boot.initrd.secrets = { "/key.bin" = /path/to/something; };
```
2. `nixos-rebuild switch`
3. `systemctl reboot`

Which results in a kernel panic, unable to mount root fs error.

**Expected behavior**
No kernel panic, it boots normally.

**Additional context**
I found this when moving to `boot.initrd.secrets` from removal of `boot.loader.grub.extraInitrd` in #85418. Digging into the files in `/boot/kernels` I noticed that the file suffixed with `-secrets` was gzipped. Decompressing the (`gzip -d`) file and recompressing it using `lzop -9` allowed me to then boot back into my machine.

**Notify maintainers**

According to `git blame`:
@shlevy 

People who might have some related interest:
@lopsided98 @Kloenk @emilazy @Mic92 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.2-ck1, NixOS, 20.09pre228622.029a5de0839 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre228622.029a5de0839"`
 - channels(sna): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90352
