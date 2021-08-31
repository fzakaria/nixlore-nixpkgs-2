From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Tue, 31 Aug 2021 21:41:44 +0000
Message-ID: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the documentation of `boot.zfs.enableUnstable`:

> The version will have already *passed an extensive test suite*, but it is more likely to hit an undiscovered bug compared to running a released version of ZFS on Linux.

(emphasis mine)

However, this specific version [*fails*](https://github.com/openzfs/zfs/runs/3467198842) the test suite. I also don't think we have [ever bumped zfsUnstable to a non-release and non-rc version](https://github.com/zhaofengli/nixpkgs/commits/0046ed37e1ed4010c68f9d1562853b63318f89a0/pkgs/os-specific/linux/zfs/default.nix). Therefore we should revert this before it hits a channel.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136340
base-commit: d2196ee6353de80a27d160244dd5defd2227587f
