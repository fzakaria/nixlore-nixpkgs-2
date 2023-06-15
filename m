From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: exit status 1 nixos-rebuild fails
Date: Thu, 15 Jun 2023 14:16:57 +0000
Message-ID: <223579.c1593155424@nixpkgs.nixlore.dev>
In-Reply-To: <223579@nixpkgs.nixlore.dev>
References: <223579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223579#issuecomment-1593155424
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I (sort of) figured out what's going on. It's not just ZFS, because I have another NixOS machine with ZFS on root where `bootctl install` works fine. When your ESP is mounted at `/boot/efi`, it works even if `/` is a ZFS mount. But if `/boot` is a ZFS mount, then it breaks. One of my machines was originally set up using a separate boot pool for GRUB compatibility, so `/boot` was a separate mount.

Here's a workaround, as root:

```
umount /boot/efi
umount /boot
mkdir -p /boot/efi
mount /boot/efi
bootctl install
```

I'll file an upstream issue in the next few days.
