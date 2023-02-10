From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.raspberryPi.uboot: add Raspberry Pi 4 support
Date: Fri, 10 Feb 2023 15:39:54 +0000
Message-ID: <207970.c1425987917@nixpkgs.nixlore.dev>
In-Reply-To: <207970@nixpkgs.nixlore.dev>
References: <207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207970#issuecomment-1425987917
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would love to see this get in. Currently running into an issue on my Pi4 where the activation script will not install (or reinstall for upgrades) firmware or bootloader binaries to `/boot`, I think a change like this may fix. I've also seen some issues filed that are caused by that behavior.

For this PR, also take a look at:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64.nix

This sd-image seems to come with support specifically for various Pis including some configuration for the Pi4 not seen in this PR

It configures the interrupt controller:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64.nix#L32-L33

And it installs additional DTBs:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64.nix#L71-L76

As a final note, I've seen @samueldr do a lot of work on Pi4 support in previous PRs. They may also have some comments
