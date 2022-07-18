From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild wrongly(?) thinks systemd-boot is "not installed in ESP"
Date: Mon, 18 Jul 2022 21:19:30 +0000
Message-ID: <93454.c1188322290@nixpkgs.nixlore.dev>
In-Reply-To: <93454@nixpkgs.nixlore.dev>
References: <93454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93454#issuecomment-1188322290
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still having this issue, I was able to fix it by not following the manual's efi setup. I used the NixOS kde install  process to erase and partition my ssd. Then removed all the settings I didn't want from the configuration.nix .
The install script added the following to my configuration.nix
`  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";`
After the installer finished I was able to use nixos-rebuild or nixos-install properly.
