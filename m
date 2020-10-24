From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/tests: follow-up to the closure reduction PR
Date: Sat, 24 Oct 2020 20:40:11 +0000
Message-ID: <101598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101598
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

This is a follow-up on #49403 where I made a big oversight regarding the QEMU executable that is being described within the NixOS module system. That package actually drives the VMs that are being started. I previously only changed the QEMU package that was used within the test driver script.

I've tried to detail the changes in the commits. Please let me know if there are any open questions and/or remarks.

While working on this I noticed that in 5500dc8 we introduced the --keep-vm-state flag and defaulted to that flag not being set. This lead to the `runInMachine` tests not longer
working and that going unnoticed for quite some time now.

cc @Ma27 @rnhmjoj #101473

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101598
base-commit: d2a28d3b38ece08992a892c8d4b1dcb45bc2588a
