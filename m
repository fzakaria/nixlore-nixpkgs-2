From: "lions-tech" <lions-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Warn, that `nixos-install` deletes existing files under /home
Date: Mon, 14 Aug 2023 06:38:56 +0000
Message-ID: <248896.c1676760962@nixpkgs.nixlore.dev>
In-Reply-To: <248896@nixpkgs.nixlore.dev>
References: <248896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248896#issuecomment-1676760962
X-GitHub-Login: lions-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to `umount /mnt/home` I received the error message `umount: /mnt/home: not mounted.`. The weird thing is, that `lsblk` shows that `/dev/sda4` is mounted under `/mnt/home`. If I `mount /dev/sda4 /mnt/home`, `lsblk` will show `/mnt/home` as mountpoint _twice_ (never seen such output before). 

It seems like this is not `nixos-install`'s fault. I will close this issue - thank you for your help.

**Edit:** This was absolutely my fault: I think I did `mount /dev/sda4 /mnt/home` _before_ I did `mount /dev/sda2 /mnt`. That of course led to confusion.
