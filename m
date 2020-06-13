From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sd_image size blown up
Date: Sat, 13 Jun 2020 09:26:55 +0000
Message-ID: <90230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90230
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Size of aarch64 sd_image has suddenly blown up a lot.

```
$ du -h --apparent-size /nix/store/xbr7337vsm75ra241aly14sbyn6gqaa7-nixos-sd-image-20.09pre130979.gfedcba-aarch64-linux.img/sd-image/nixos-sd-image-20.09pre130979.gfedcba-aarch64-linux.img
3.3G    /nix/store/xbr7337vsm75ra241aly14sbyn6gqaa7-nixos-sd-image-20.09pre130979.gfedcba-aarch64-linux.img/sd-image/nixos-sd-image-20.09pre130979.gfedcba-aarch64-linux.img
```
whereas on commit 029a5de08 it was
```
$ du -h --apparent-size /nix/store/8wagkkk7f2s1v4g6fzdd0xg4q60g8ycv-nixos-sd-image-20.09pre228622.029a5de0839-aarch64-linux.img/sd-image/nixos-sd-image-20.09pre228622.029a5de0839-aarch64-linux.img.bz2 
646M    /nix/store/8wagkkk7f2s1v4g6fzdd0xg4q60g8ycv-nixos-sd-image-20.09pre228622.029a5de0839-aarch64-linux.img/sd-image/nixos-sd-image-20.09pre228622.029a5de0839-aarch64-linux.img.bz2
```

**To Reproduce**

```bash
$ env NIX_REMOTE='ssh-ng://aarch64.nixos.community?compress=true' nix build -f nixos/release.nix --argstr system aarch64-linux sd_image.aarch64-linux
```
Hydra: https://hydra.nixos.org/build/122144214
- - -
This blocks the `nixos-unstable` channel ATM.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90230
