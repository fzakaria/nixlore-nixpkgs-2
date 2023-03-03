From: "ryanbooker" <ryanbooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Fri, 03 Mar 2023 08:05:07 +0000
Message-ID: <179701.c1453130094@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1453130094
X-GitHub-Login: ryanbooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, this almost works:
```
nix-build nixos -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64.nix -A config.system.build.sdImage --system aarch64-linux
```
It starts building, and then:
```
building '/nix/store/bxqfqa3yxp8w4kyfac07aqq9nw126lzf-config.txt.drv'...
building '/nix/store/ifci4y1rakx0a1db2fp9k1iyy2qg8vq1-nixos-manual-combined.drv' on 'ssh-ng://builder@localhost'...
building '/nix/store/p67b4n2912hz23rqsgvx5r8pn5gnrdnf-options-docbook.xml.drv' on 'ssh-ng://builder@localhost'...
/nix/store/fz80arp0cldc6lprk1z11g3d62vpmj78-bash-5.2-p15/bin/bash: /nix/store/fz80arp0cldc6lprk1z11g3d62vpmj78-bash-5.2-p15/bin/bash: cannot execute binary file
copying 0 paths...
building '/nix/store/ifci4y1rakx0a1db2fp9k1iyy2qg8vq1-nixos-manual-combined.drv'...
error: builder for '/nix/store/bxqfqa3yxp8w4kyfac07aqq9nw126lzf-config.txt.drv' failed with exit code 126;
       last 1 log lines:
       > /nix/store/fz80arp0cldc6lprk1z11g3d62vpmj78-bash-5.2-p15/bin/bash: /nix/store/fz80arp0cldc6lprk1z11g3d62vpmj78-bash-5.2-p15/bin/bash: cannot execute binary file
       For full logs, run 'nix log /nix/store/bxqfqa3yxp8w4kyfac07aqq9nw126lzf-config.txt.drv'.
error: 1 dependencies of derivation '/nix/store/np5r3159q0acgl1c85gzpy02mji1calk-nixos-sd-image-23.05pre-git-aarch64-linux.img.drv' failed to build
```
nix log contains:
```
/nix/store/fz80arp0cldc6lprk1z11g3d62vpmj78-bash-5.2-p15/bin/bash: /nix/store/fz80arp0cldc6lprk1z11g3d62vpmj78-bash-5.2-p15/bin/bash: cannot execute binary file
```
I think it may be time to install nix on the raspberry pi's standard install, and then build the nixos image there.
