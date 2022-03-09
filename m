From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeePassXC 2.6.6 crashes when opening file chooser (no GSettings schemas)
Date: Wed, 09 Mar 2022 18:16:45 +0000
Message-ID: <163482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163482
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Any action that would normally open a file chooser (like attaching a file, or selecting an ssh key) instead results in a crash.
If launched from a terminal, the error message
```
(keepassxc:55464): GLib-GIO-ERROR **: 19:01:58.207: No GSettings schemas are installed on the system
```
is shown.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add a new entry in KeePassXC
2. Go to Advanced, Attachments and click 'add'
3. KeePassXC crashes

### Expected behavior
A file chooser should open, no crash.

### Notify maintainers

@jonafato @turion

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.26, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.336340.2ebb6c1e5ae, nixos-master, nixos-stable-21.11.336340.2ebb6c1e5ae, nixos-unstable-22.05pre358986.062a0c5437b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163482
