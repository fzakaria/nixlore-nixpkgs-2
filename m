From: "shpinog" <shpinog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 90% performance drop driver 520.56.06
Date: Sat, 05 Nov 2022 20:27:24 +0000
Message-ID: <199764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199764
X-GitHub-Login: shpinog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When switching the driver from 470 to 515\520, there is a drop in performance.
amd w600(radeon) + p106-100 system. Rendering on nvidia, with output to monitors connected to amd.





Environment variables remain the same, only the driver actually changes.

The situation is the same on both X and Wayland.

nvidia-smi shows that the process is running on the video card. At the same time, I get 15 fps in dota2, together 120-150 fps

Also, any combination of 470 drivers with kernel above 5.4 may result in the inability to do a nixos-rebuild switch after booting into a system with them.

I tried different combinations of kms, prime sync\offload. The problem is clearly on the side of the driver or somewhere else. When using wayland, the X settings should not affect anything, but changing the driver version leads to a performance drop.

sorry for google translate


UPD:

All versions up to 520 work one way or another, sometimes you need to find the right version of the kernel. All this began to work over time, after the next rebuild-switch.
Now for version 525.60 on any available core, I get 10% performance out of 100%.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199764
