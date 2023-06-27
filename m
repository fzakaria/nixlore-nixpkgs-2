From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krop fails on wayland
Date: Tue, 27 Jun 2023 23:19:36 +0000
Message-ID: <240219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240219
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing with the latest nixpkgs:
```
$ nix run github:nixos/nixpkgs/dde8c4b5df4d75d79c4342e7aea2aa7388c32877#krop
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

zsh: abort (core dumped)  nix run github:nixos/nixpkgs/dde8c4b5df4d75d79c4342e7aea2aa7388c32877#krop
```

Working with an old version:
```
nix run github:nixos/nixpkgs/eabc38219184cc3e04a974fe31857d8e0eac098d#krop
qt.qpa.wayland: EGL not available
```

### Notify maintainers

@leenaars

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-21.11"`
 - channels(ryan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240219
