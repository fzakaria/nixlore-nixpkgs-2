From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: fix isoImage.grubTheme = null; logic
Date: Tue, 26 Nov 2024 12:45:06 +0000
Message-ID: <156754.c2500708072@nixpkgs.nixlore.dev>
In-Reply-To: <156754@nixpkgs.nixlore.dev>
References: <156754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156754#issuecomment-2500708072
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin  I believe this broke the installer iso on master:

The parent 914616a6b6ee96a73a5b015ff9c5b5837de4cfa3 builds ine, since fa4b9638fa6d889d422fd8ee0e5337ba0c3ce678 I get the following

```
nixpkgs/nixos on  HEAD (fa4b963) [?]
❯ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix -K

these 4 derivations will be built:
  /nix/store/1vshq09zfmvkjl1vg1hjwn7yznfpxfns-efi-image_eltorito.drv
  /nix/store/fq15h7g2laag1y8w7j19g226hqjmssp8-isolinux.cfg-in.drv
  /nix/store/a8kxzd0a2r8i70dik3qbb40rnwssz5am-isolinux.cfg.drv
  /nix/store/l65d9k1r8975znm6hiimxg3zk7hhmpca-nixos-25.05pre-git-x86_64-linux.iso.drv
building '/nix/store/fq15h7g2laag1y8w7j19g226hqjmssp8-isolinux.cfg-in.drv'...
building '/nix/store/1vshq09zfmvkjl1vg1hjwn7yznfpxfns-efi-image_eltorito.drv'...
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 608: unexpected EOF while looking for matching `''
note: keeping build directory '/tmp/nix-build-efi-image_eltorito.drv-0'
error: builder for '/nix/store/1vshq09zfmvkjl1vg1hjwn7yznfpxfns-efi-image_eltorito.drv' failed with exit code 2;
       last 1 log lines:
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 608: unexpected EOF while looking for matching `''
       For full logs, run 'nix log /nix/store/1vshq09zfmvkjl1vg1hjwn7yznfpxfns-efi-image_eltorito.drv'.
note: keeping build directory '/tmp/nix-build-isolinux.cfg-in.drv-0'
error: 1 dependencies of derivation '/nix/store/l65d9k1r8975znm6hiimxg3zk7hhmpca-nixos-25.05pre-git-x86_64-linux.iso.drv' failed to build
```

Line 608 in the mentioned file is "usage_size=..." below, but it might be due to the single quote on 602 (first in this snippet)?
```

"/EFI/BOOT/{grub.cfg,*.EFI,*.efi} ./EFI/BOOT

# Rewrite dates for everything in the FS
find . -exec touch --date=2000-01-01 {} +

# Round up to the nearest multiple of 1MB, for more deterministic du output
usage_size=$(( $(du -s --block-size=1M --apparent-size . | tr -cd '[:digit:]') * 1024 * 1024 ))
```
