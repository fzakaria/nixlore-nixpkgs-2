From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 20:14:35 +0000
Message-ID: <161788.c1114326558@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114326558
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think what happens is when NixOS installs systemd boot, it installs to both `EFI/systemd/systemd-bootx64.efi` and `EFI/BOOT/BOOTX64.efi`. I think you can see the output if you run `sudo bootctl install`

yes, that explains the 2 named entries

```
[root@nixos:~]# bootctl install
Copied "/nix/store/nbh44x952xhivydhgi5a7bgvnb6l35b1-systemd-250.4/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/efi/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/nbh44x952xhivydhgi5a7bgvnb6l35b1-systemd-250.4/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/efi/EFI/BOOT/BOOTX64.EFI".
Random seed file /boot/efi/loader/random-seed successfully written (512 bytes).
Successfully initialized system token in EFI variable with 512 bytes.
Created EFI boot entry "Linux Boot Manager".
```

![signal-2022-05-01-220704](https://user-images.githubusercontent.com/91113/166162924-fda8ecd5-63a1-4497-b068-4326354bf037.jpeg)

But there is also the unnamed 1TB disk entry and when i select that, the screen gets black and i think nothing is bootet at all.

Can you reproduce that on hardware?

Might not be related to the changes here, so we could debug it outside in another issue.
