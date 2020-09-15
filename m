From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plover.dev: broken in nixos-unstable (master)
Date: Tue, 15 Sep 2020 19:31:37 +0000
Message-ID: <98069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98069
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
plover in latest nixpkgs-master and nixos-unstable segfaults on start

**To Reproduce**
Steps to reproduce the behavior:
```
$ plover
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

Aborted (core dumped)
```

**Expected behavior**
plover should start and not crash.

**Additional context**
This seems related to commit 7c07beb2a9388e78343ecb37caa739b0c9bbc4d4. Reverting that commit makes plover start again.

**Notify maintainers**
@Twey @KoviRobi @ttuegel 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.64, NixOS, 21.03pre243434.e0759a49733 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre243434.e0759a49733, home-manager"`
 - channels(dna): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98069
