From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: fix isoImage.grubTheme = null; logic
Date: Tue, 22 Mar 2022 03:01:30 +0000
Message-ID: <156754.c1074674853@nixpkgs.nixlore.dev>
In-Reply-To: <156754@nixpkgs.nixlore.dev>
References: <156754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156754#issuecomment-1074674853
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. It doesn't even build. May have stumbled upon deeper bug.

Without patch, `isoImage.grubTheme = null;`

```
error: cannot coerce null to a string

       at /nix/store/w748fpqx5fjxa3b1j10c5lyashbrvm36-source/nixos/modules/installer/cd-dvd/iso-image.nix:321:14:

          320|     hiddenentry 'GUI mode' --hotkey 'g' {
          321|       $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/EFI/boot/grub-theme/%P\n")
             |              ^
          322|       set textmode=false
(use '--show-trace' to show detailed location information)
```

at head
 `curl https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/156754.diff | git apply -v --index`

With patch (`isoImage.grubTheme = null;`, and default)

```
error: builder for '/nix/store/gllbslpsbviv88vy7khcz9q1p0j9r1kp-efi-image_eltorito.drv' failed with exit code 2;
       last 1 log lines:
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 608: unexpected EOF while looking for matching `''
       For full logs, run 'nix log /nix/store/gllbslpsbviv88vy7khcz9q1p0j9r1kp-efi-image_eltorito.drv'.
```

and `nix log /nix/store/gllbslpsbviv88vy7khcz9q1p0j9r1kp-efi-image_eltorito.drv`
```/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 608: unexpected EOF while looking for matching `''```

Derivation attached
[7nwzgj5jyg6ixkj735kwzbidhqw29f4m-efi-image_eltorito.drv.txt](https://github.com/NixOS/nixpkgs/files/8320680/7nwzgj5jyg6ixkj735kwzbidhqw29f4m-efi-image_eltorito.drv.txt)
