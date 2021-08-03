From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Tue, 03 Aug 2021 20:06:16 +0000
Message-ID: <132583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/131760 was made to avoid
a specific configuration conflict that erred out for multiple definitions of "/" when the installer where overlayed
on any existing host configuration.

---

Problem 1: It turns out that in also other mount points can conflict.

Solution 1: use `mkOverride 60` for all mount points (even for the ones unlikely causing conflict for consistency sake)

---

Problem 2: It turns out that on an installation media for a fresh machine (before formatting), we usually don't have any devices yet formatted. However defining for example `fileSystems.<nme>.device = "/dev/disk/by-label/..."`, in newer versions of nixos, seems to make the system startup fail. Similarly waiting for a non-existent swap device does not make the startup fail, but has a 1:30 min timeout.

Solution 2: For an installation medium, soft-override ("unless users know what they are doing") the entire `fileSystems` and `swapDevices` definitions.

---

Generalization of this knowledge into: `mkImageMediaOverride`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132583
base-commit: 88e451423f6ed220190edb026ed7ef453e9c0fa7
