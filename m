From: "tartavull" <tartavull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package incorrectly labelled as available in darwin
Date: Sat, 21 Jan 2023 01:15:46 +0000
Message-ID: <211858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211858
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/development/python-modules/torch/default.nix#L329 indicates that is is available on darwin but it depends on `linuxHeaders_5_19` which is not available on darwin.

```
 nix-shell -p python310Packages.torch                                                                                                                                                  ~/code/tinygpt
error: Package ‘linux-headers-5.19.16’ in /nix/store/10cy1hf6q8dxvhij5xjg3ki44fprasx0-nixpkgs/nixpkgs/pkgs/os-specific/linux/kernel-headers/default.nix:109 is not supported on ‘aarch64-darwin’, refusing to evaluate.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211858
