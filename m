From: "lions-tech" <lions-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Warn, that `nixos-install` deletes existing files under /home
Date: Sun, 13 Aug 2023 16:02:01 +0000
Message-ID: <248896.c1676399863@nixpkgs.nixlore.dev>
In-Reply-To: <248896@nixpkgs.nixlore.dev>
References: <248896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248896#issuecomment-1676399863
X-GitHub-Login: lions-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank your, for the quick replies.

> This is certainly not what `nixos-install` does… We need more information about your problem.

Ok, good to know :sweat_smile: 

The disk has four partitions:
- sda1, `1024M`, `fat32` mounted at `/mnt/boot`
- sda2, `79.5G`, `ext4`  mounted at `/mnt`
- sda3, `16G`, `swap` activated with `mkswap -L swap /dev/sda3; swapon /dev/sda3`
- sda4, `369.3G`, `ext4` mounted at `/mnt/home`

`ls -laR /mnt/home` shows, the directories it contains are now empty.

> It smells to me like you simply didn't declare your home partition in `fileSystems`. Check `mount` whether there's actually anything mounted at `/home`.

My configuration is on GitHub: https://github.com/lions-tech/personal-machine-config

Anything else, you need to know?
