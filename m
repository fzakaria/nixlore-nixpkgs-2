From: "carlosneves0" <carlosneves0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4B secondary monitor not working
Date: Sat, 05 Jun 2021 14:35:50 +0000
Message-ID: <125714.c855249010@nixpkgs.nixlore.dev>
In-Reply-To: <125714@nixpkgs.nixlore.dev>
References: <125714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125714#issuecomment-855249010
X-GitHub-Login: carlosneves0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip! After searching, I came up with this configuration:

```nix
boot.loader = {
    grub.enable = false;
    generic-extlinux-compatible.enable = true;
    raspberryPi = {
      enable = true;
      uboot.enable = true;
      version = 4;
      firmwareConfig = ''
        max_framebuffers=2
      '';
    };
  };
```
```
# nixos-rebuild switch && reboot
```

It **did not work**.

---

This worked:

```
# mount /dev/disk/by-label/FIRMWARE /mnt
# printf '\nmax_framebuffers=2' >> /mnt/config.txt
# umount /mnt && reboot
```

Is there a way to make the declarative config work?
