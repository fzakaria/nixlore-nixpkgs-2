From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix some pitfalls from the Raspberry Pi 4 specific sd image
Date: Thu, 11 Jun 2020 03:39:23 +0000
Message-ID: <90119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90119
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The SD image is not exactly trivial to use if you are not intimately knowledgeable of the way our default generic aarch64 image is built. That is, we have only shoe-horned the rpi4 kernel, and rpi boot chain on top of that default image.

This change aims to square the circle, and make it less trivial to get things wrong.

The main change is that we are naming the FAT32 partition something more obvious *for this use case*, `NIXOS_BOOT`, and we are also mounting it by default so new generations will boot as expected.

This is needed since I haven't managed to get `u-boot` booting NixOS on the pi4 yet, and the mainline kernel is (supposedly) still not there yet.

###### What does this change??

Well, mainly, it makes the difference in this image, compared to the default, much more obvious. Hopefully fixing the issue where users ended up confused with boot "reverting" to an old generation.

The main thing to look out for, is that we're going to have to ask users to list from `/dev/disk/by-label` to know the label of the filesystem, and *then* validate it's properly mounted.

I had a "first boot" boot once, though could not reproduce with a fresh image, where the `neededForBoot` `/boot` partition didn't end up mounting, and the boot didn't fail. It was mounted after a reboot. I don't think that if it is an issue, that is an issue specific to the changes here, but I don't know what it could be.

###### Things done

This was tested using cross-compilation, and using #89717 commits.

Verified to boot on a raspberry pi 4.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90119
base-commit: 5528185628098a136a9383d8cb32bf2232ca87c0
