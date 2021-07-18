From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mixxx: udev rules not installed properly
Date: Sun, 18 Jul 2021 11:41:16 +0000
Message-ID: <130544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130544
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When adding `services.udev.packages = [ pkgs.mixxx ];` to the NixOS configuration the udev rules do not get installed.

**To Reproduce**
Steps to reproduce the behavior:
1. Open mixxx with a DJ controller plugged in.
2. The controller is not recognized by mixxx

**Expected behavior**
The udev rules are in the correct folder i.e. `$out/lib/udev/rules.d` or `$out/etc/udev/rules.d` and therefore the udev service does not recognizes them. 

**Additional context**
The fix in #92854 worked for me after a little modification (the rules file got renamed). 

**Notify maintainers**
@prusnak @goibhniu @bfortz

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.4-rt11, NixOS, 21.11.20210717.bdc0044 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05pre278406.d3f7e969b98, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130544
