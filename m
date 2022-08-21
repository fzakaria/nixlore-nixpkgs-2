From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Sun, 21 Aug 2022 15:29:25 +0000
Message-ID: <186963.c1221567715@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1221567715
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh, I found the culprit:

https://github.com/NixOS/nixpkgs/blob/9a91318fffec81ad009b73fd3b640d2541d87909/nixos/modules/system/boot/stage-2.nix#L22-L26

It has nothing to do with the systemd units! Now it makes more sense.
