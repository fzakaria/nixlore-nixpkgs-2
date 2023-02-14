From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goldendict: crash when add new paths to search dictionaries
Date: Tue, 14 Feb 2023 23:49:41 +0000
Message-ID: <216396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216396
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently, most functions work without problem. However, when I try to add new paths to search dictionaries, it crashes with the following error message:
```
(goldendict:78197): GLib-GIO-ERROR **: 22:51:51.532: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  goldendict
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run goldendict
2. Select _Edit > Dictionaries > Source > Add_
3. It crashes

### Expected behavior
A dialog should pop up to select the path.

### Additional context

* Reproduced using the latest master branch of this repo.
* Using startx and qtile as the window manager
* I've submitted a PR to fix this issue (see https://github.com/NixOS/nixpkgs/pull/215435)

### Notify maintainers

@gebner @astsmtl @sikmir

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - System: `"x86_64-linux"`
 - host os: `Linux 6.1.10, NixOS, 23.05 (Stoat), 23.05pre452326.fab09085df1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216396
