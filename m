From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to put NixOS on BTRFS Root on Raspberry Pi?
Date: Tue, 10 Aug 2021 22:43:51 +0000
Message-ID: <133435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133435
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been struggling for a couple months to figure out how to get nixos on a BTRFS root working on a Raspberry Pi 3. The GitHub issues template leads to [support.md](https://github.com/NixOS/.github/blob/master/SUPPORT.md) which suggests posting at SO, but that got closed (big surprise).

My prior discussions / help requests:

- https://www.reddit.com/r/NixOS/comments/o6sjbu/rpi_nixos_on_btrfs/
- https://discourse.nixos.org/t/raspberry-pi-nixos-on-btrfs-root/
- https://stackoverflow.com/questions/68705921/how-to-put-nixos-on-btrfs-root-on-raspberry-pi (now closed)

I think the title covers what I'm hoping to achieve, but essentially I'm hoping to have NixOS running on an RPi3 with ideally the only partitions being the `FAT32` boot partition (`/dev/disk/by-label/FIRMWARE`) and the BTRFS partition.

I've tried several approaches, including:
-  modifying the existing `/etc/nixos/configuration.nix` on a running system: doesn't seem to modify the layout of the root device (ext4 by default)
- cloning the default EXT4 system to an existing BTRFS setup and then trying to clone that back: was able to boot, but seemed to require the ext4 root (presumably to load an initramfs) in order to boot the BTRFS root
- using a docker container to build a custom SD card image with BTRFS support built into the boot partition

I haven't had any luck. I've detailed my adventures in the posts linked above, but I'm happy to copy additional details here if it's helpful. I've done dozens of hours of googling without finding a setup that matches what I'm looking for.

Can anyone point me in the right direction? Is there a documented way for a user to build an SD image for Raspberry Pi with customizations (such as BTRFS support) to the boot partition / u-boot configuration?

Many thanks in advance for any suggestions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133435
