From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `webkitgtk`,`webkitgtk_4_1`: fail to build on Hydra
Date: Fri, 02 Dec 2022 15:05:27 +0000
Message-ID: <204124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204124
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to the latest `nixpkgs-unstable`.
2. `nixos-rebuild switch` or try to install, for instance, `telegram-desktop` or `lutris`.

### Build log
https://hydra.nixos.org/build/200398100
https://hydra.nixos.org/build/200399787

### Additional context
WebKitGTK is not cached and forces a local rebuild. I didn't test whether the local build fails or not but judging by Hydra logs it seems like the build job got OOM'd or otherwise timed out. Building WebKitGTK locally is too burdensome for most of the users and it currently blocks updating a few packages.

### Notify maintainers
@NixOS/gnome
@grahamc (In case that's an issue with Hydra)

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20221125.55b3f68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/bakb5md3rx6p1dvsf8p4fpaflg5aakd4-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204124
