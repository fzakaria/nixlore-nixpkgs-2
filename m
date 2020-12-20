From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild build-vm-with-booloader" with systemd-boot is broken again
Date: Sun, 20 Dec 2020 13:17:43 +0000
Message-ID: <107255.c748606728@nixpkgs.nixlore.dev>
In-Reply-To: <107255@nixpkgs.nixlore.dev>
References: <107255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107255#issuecomment-748606728
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling ~systemd-boot~ efi settings from configuration.nix results in

```
[...]
mkfs.fat 4.1 (2017-01-24)
insmod: ERROR: could not insert module /nix/store/1ibmgfr13r8b6xyn4f0wj115819f359c-linux-5.4.83/lib/modules/5.4.83/kernel/fs/efivarfs/efivarfs.ko.xz: No such device
updating GRUB 2 menu...
[...]
```

So the insmod error is the same, but now the init script doesn't die on `mount: /sys/firmware/efi/efivars: mount point does not exist.`
