From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS AMI Boot Time and Disk Improvements
Date: Fri, 30 Oct 2020 17:58:31 +0000
Message-ID: <102176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102176
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I hit an issue where I needed a machine's root disk to be larger than 2TB, but that was impossible because we use(d) MBR. It took quite a lot of time, effort, and surgery to bodge a fix in to place. Not wanting to hit this again, it has caused a number of patches fixing various issues I've hit. Ideally, I'd like to backport to 20.09 if @jonringer and @worldofpeace will have it.

- [x] https://github.com/NixOS/nixpkgs/pull/102171 - stage-1: modprobe ext{2,3,4} before resizing (so resizing takes less than 45 minutes)
- [x] https://github.com/NixOS/nixpkgs/pull/102172 - stage-1: add datestamps to logs
- [x] https://github.com/NixOS/nixpkgs/pull/102173 - create-amis.sh: fixup shellcheck issues, improve error logging, and add configurable service names
- [x] https://github.com/NixOS/nixpkgs/pull/102174 - AMI root partition table: use GPT to support >2T partitions (I'd like @samueldr and @cleverca22 to review this one if possible)
- [x] https://github.com/NixOS/nixpkgs/pull/102175 - amazon-image: random.trust_cpu=on to cut 10s from boot

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102176
