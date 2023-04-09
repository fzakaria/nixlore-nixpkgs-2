From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: wire up new memtest efi binary into bootloaders
Date: Sun, 09 Apr 2023 00:26:21 +0000
Message-ID: <199663.c1501005935@nixpkgs.nixlore.dev>
In-Reply-To: <199663@nixpkgs.nixlore.dev>
References: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663#issuecomment-1501005935
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the correct issue (happy to open a new one), on `aarch64-linux` (Raspberry Pi) enabling memtest with
```
boot.loader.systemd-boot.memtest86.enable = true;
nixpkgs.config.allowUnfree = true;
```
results in a 0 byte sized file on my `/boot` partition. 

```
# ls -la /boot/EFI/nixos/.extra-files/efi/memtest86/
total 8
drwxr-xr-x 2 root root 4096 Apr  9 00:14 .
drwxr-xr-x 3 root root 4096 Apr  9 00:14 ..
-rwxr-xr-x 1 root root    0 Apr  9 00:14 BOOTX64.efi
```
I verified it's not an issue of disc size.
