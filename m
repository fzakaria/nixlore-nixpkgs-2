From: "alehed" <alehed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Black screen on boot in nixos 21.05
Date: Thu, 10 Jun 2021 11:51:42 +0000
Message-ID: <126473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126473
X-GitHub-Login: alehed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After updating to nixos 21.05, nixos only shows a single _ in the top left corner on startup and nothing else. Removing all xorg related things from the configuration.nix causes it to boot normally.

It seems that this is because sddm crashes on startup, so the login screen is not presented. The journalctl log can be found [here](https://gist.github.com/alehed/7934a21c675f8685b7a158b00c9fe79f).

This issue might be related to #119822.

**To Reproduce**
My nix configuration is [here](https://gist.github.com/alehed/7934a21c675f8685b7a158b00c9fe79f).

1. Build the nix configuration in the current nixos-21.05 channel with `nixos-rebuild switch --upgrade`
2. Reboot

**Expected behavior**
The login screen is shown on boot.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
My machine is a Lenovo ThinkPad T470p.

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.3707.46ba1c34583 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(alex): `""`
 - channels(root): `"nixos-21.05.876.60cce7e5e1f, nixos-unstable-21.11pre294109.fbfb79400a0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Note that this is run when booted from 20.09 via booting into a previous version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126473
