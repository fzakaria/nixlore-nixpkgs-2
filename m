From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia: improve robustness of udev rules
Date: Sat, 16 Jul 2022 02:35:05 +0000
Message-ID: <181674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181674
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Basically stolen from:
https://github.com/NVIDIA/yum-packaging-nvidia-kmod-common/blob/main/60-nvidia.rules
minus the `-Z` flag to `mknod` which is only relevant for selinux so I don't think is needed

fixes #165719

Supercedes #126604

Tried to ping the author but was unresponsive so far, and the udev issue is rather a annoying one (since it grinds my system to a halt), so I'd rather get this merged sooner than later.

This also adds a few additional changes to consistently detect the device minor instead of hardcoding it, which was already being done in the uvm rules, so might as well do it for all of them for consistency

###### Things done

I'm using it right now and it works as advertised.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181674
base-commit: 11c4f0209ce1d156003d871c2ab62e60add51a32
