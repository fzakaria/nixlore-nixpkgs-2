From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/k3s: start after network-online.target
Date: Thu, 30 Mar 2023 00:43:18 +0000
Message-ID: <223823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223823
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/k3s: start after network-online.target

Fixes #103158

Wants `network.service` does not exist:

![image](https://user-images.githubusercontent.com/5861043/228700434-c2c06f61-46d9-440e-8512-034bfd132617.png)

Thought of `network.target`. But Arch Wiki says it is not necessary:

![image](https://user-images.githubusercontent.com/5861043/228702017-f74a5a1b-8e71-4353-b6b7-88b7792b92ef.png)

* https://wiki.archlinux.org/title/Systemd#Targets

Will remove `wants = [ "network.target" ]` then.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223823
base-commit: a8636efe2df64047cd58898010a72f73efd56722
