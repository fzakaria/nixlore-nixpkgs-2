From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot tests failing on aarch64-linux on Hydra
Date: Sun, 06 Nov 2022 12:02:36 +0000
Message-ID: <199843.c1304784971@nixpkgs.nixlore.dev>
In-Reply-To: <199843@nixpkgs.nixlore.dev>
References: <199843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199843#issuecomment-1304784971
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpt from the log of a build failure:
```
Created EFI boot entry "Linux Boot Manager".
ignoring default profile in the list of boot entries because of the following error:
[Errno 28] No space left on device: '/nix/store/l36wj882j5jrqyzd23zaxhx7yfd9aqmy-initrd-linux-5.15.76/initrd' -> '/boot/efi/nixos/l36wj882j5jrqyzd23zaxhx7yfd9aqmy-initrd-linux-5.15.76-initrd.efi'
Traceback (most recent call last):
  File "/nix/store/yakwqj65fbc2s5ara7s43cdj66523fnb-systemd-boot", line 315, in <module>
    main()
  File "/nix/store/yakwqj65fbc2s5ara7s43cdj66523fnb-systemd-boot", line 301, in main
    mkdir_p("/boot/efi/nixos/.extra-files")
  File "/nix/store/yakwqj65fbc2s5ara7s43cdj66523fnb-systemd-boot", line 139, in mkdir_p
    os.makedirs(path)
  File "/nix/store/lpkjf7lrrsy0vc0ybvsnvn9q46c00may-python3-3.10.8/lib/python3.10/os.py", line 225, in makedirs
    mkdir(name, mode)
OSError: [Errno 28] No space left on device: '/boot/efi/nixos/.extra-files'
```
https://hydra.nixos.org/build/197679170/nixlog/1

Perhaps 60M is too small: https://github.com/NixOS/nixpkgs/blob/f804318543bece66b7d0cd55163c19ac8a83dcb0/nixos/modules/virtualisation/qemu-vm.nix#L214
