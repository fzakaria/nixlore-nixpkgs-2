From: "bhansconnect" <bhansconnect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zramswap.memoryPercent is incorrect or at least misleading
Date: Sun, 08 Nov 2020 01:06:11 +0000
Message-ID: <103106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103106
X-GitHub-Login: bhansconnect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently zramswap.memoryPercent is defined as:
```
Maximum amount of memory that can be used by the zram swap devices
(as a percentage of your total memory). Defaults to 1/2 of your total
RAM. Run <literal>zramctl</literal> to check how good memory is
compressed.
```
with a default value of 50 percent of the ram.

This value is then used to create the value that is passed to `zramctl --size`. This specifies the disk size of zram which is the `limit on the uncompressed amount of data`. Zram tends to have a compression ratio between 2:1 and 3:1 (generally much closer to 3:1) What this means in reality is that by specifying a memoryPercent of 50% only 15-25% of the ram will be used for zram.

**Expected behavior**
When using memoryPercent of 50, 50% of the memory should be used by zram. If you want zram to actually be able to use half of your ram, the `zramctl --size` should be set to approximately 150% of the memory size. In case your data is not very compressible and you want to ensure a ram limit of exactly 50%, you can `echo "50% memsize" > /sys/block/zram0/mem_limit`.

I think at a minimum the definition of memoryPercent should be rewritten, but if we want things to be as easy as possible to configure, we should expose both parameters `mem_limit` and `disksize` mentioning the expected compression ratio of 3:1. Also, we should give a good default of `mem_limit=50% of memory` and `disksize=150% of memory`.

I have never done nix development before, but I could probably make a pull request for this if wanted.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103106
