From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 08 Sep 2020 20:09:11 +0000
Message-ID: <91295.c689108967@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-689108967
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested via executing:
```
mkdir -p /etc/nixos/modules/system/boot/loader/raspberrypi/
wget 'https://raw.githubusercontent.com/NixOS/nixpkgs/0ed97a81168b3c725f8a6555d2f005bd62709ca2/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix' -O /etc/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix
wget 'https://raw.githubusercontent.com/NixOS/nixpkgs/0ed97a81168b3c725f8a6555d2f005bd62709ca2/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh' -O /etc/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
wget 'https://raw.githubusercontent.com/NixOS/nixpkgs/0ed97a81168b3c725f8a6555d2f005bd62709ca2/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix' -O /etc/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
```
then adding to `/etc/nixos/configuration.nix`:
```
  disabledModules = [ "system/boot/loader/raspberrypi/raspberrypi.nix" ];
  imports = [ ./modules/system/boot/loader/raspberrypi/raspberrypi.nix ];
```
then `nixos-rebuild build`. The build works fine and I didn't see it fetch a ton of Haskell, so I think the change worked.
