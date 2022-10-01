From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add note/warning about wipefs if older filesystem signatures were left during installation
Date: Sat, 01 Oct 2022 15:43:41 +0000
Message-ID: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I've run into a bug where after having create a ZFS pool on `/dev/sda1`, destroyed it and then ran `mkfs.fat` on `/dev/sda1`, no bootloader could be installed, all of my attempt at making `nixos-install` work, bluntly failed when installing the booloader.

Investigating this issue, with the help of folks from NixOS official Matrix, led me to discover that ZFS left signatures, that the `mkfs.fat` didn't overwrite.

Hence, my proposal for this note in the official manual.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193929
base-commit: 2380304ae4975ef0d6ba13b64f990e94e8c5fdbb
