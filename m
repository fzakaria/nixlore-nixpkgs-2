From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS has issues with performace on btrfs filesystem.
Date: Sun, 11 Apr 2021 05:23:08 +0000
Message-ID: <119100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119100
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I had a year old NixOS installation on btrfs + encryption alongwith a swap partition with zswap enabled. I was and still am using the nix flakes with my configuration. I didn't notice this right away but I had a lot performance issues when the OS booted up because I had enabled auto garbage collection and store optimizations in my configuration. After disabling those performance was reasonable but always came up whenever I used the nix command. I also checked my fstab there were no options like noatime,space_cache present which are supposed to increase the speed, so I did add those to my configuration but it didn't help a lot. I have reinstalled my system with xfs + encryption and these issues don't seem to be present anymore. So my guess would be these issues came up because I had not disabled copy-on-write for btrfs on nix store. So if possible can someone test this out? I might have provided more info by using a virtual machine but I have a data cap and online classes sorry.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119100
