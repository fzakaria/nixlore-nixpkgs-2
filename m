From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-unstable: options-docbook fails because of nextcloud18
Date: Sat, 13 Mar 2021 09:19:25 +0000
Message-ID: <116159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116159
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Recently nextcloud 18 was removed from nixpkgs, but it is still present in the related package list of nixos/modules/services/web-apps/nextcloud.nix. These related packages are evaluated when building the nixos-manpages/options-docbook which prevents a system from updating even without using nextcloud

**To Reproduce**
Steps to reproduce the behavior:
1. Use current nixos-unstable without having nextcloud enabled but have the manpages enabled
2. `nixos-rebuild switch`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nextcloud18
# a list of nixos modules affected by the problem
module: nextcloud
```

cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116159
