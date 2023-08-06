From: "re-ynd" <re-ynd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Sun, 06 Aug 2023 12:12:42 +0000
Message-ID: <243026.c1666838456@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1666838456
X-GitHub-Login: re-ynd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue when I upgraded my flake a couple of weeks ago. Today I decided to upgrade again, by 

1. changing `boot.loader.grub.efiInstallAsRemovable = true;` (which is false by default I suppose), and `boot.efi.canTouchEfiVariables = false;`.
2,. Then I removed everything under /boot with `sudo rm -rv /boot/*` (make a copy of /boot if you are worried). The /boot will be generated again after switching (the next command)
3. Run `sudo nixos-rebuild switch --flake .#my-laptop`.

After rebooting everything worked fine. I undid my changes to config (from step 1 above). Now, I am not sure if this issue has already been fixed by grub/Nix or if my config changes fixed the issue, either way I have a working system now.
