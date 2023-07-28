From: "mneiner" <mneiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Fri, 28 Jul 2023 01:33:45 +0000
Message-ID: <243026.c1654845125@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1654845125
X-GitHub-Login: mneiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While booted normally I did the following:

Used EFIBOOTMGR to remove the one boot entry I had for my existing installation.
Then did pacman -Rs grub to remove grub from my system
Then removed both /boot/EFI and /boot/grub  directories     (used sudo rm -r )
Then reinstalled latest grub using pacman -S grub
Then performed normal grub-install and grub config commands per distro instructions.

I am now able to boot into my machine using the most recent grub with no issues.

Prior to this, I had three grubx64.efi files in my EFI directory on my ESP.  Each one had a different path within /boot/EFI

This was due to me erroneously faltering around and choosing different paths during various grub-install commands, after routine grub updates. This was going on since last December when my system was built.  
.
It finally caught up to me.

I now only have one grubx64.efi file in my EFI folder .

It's path is /boot/EFI/GRUB/grubx64.efi.
