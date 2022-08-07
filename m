From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bubblewrap doesn't work on Wayland terminals launched with a KDE shortcut
Date: Sun, 07 Aug 2022 18:23:57 +0000
Message-ID: <185582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185582
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

EDIT: This might affect other programs too. 

Attempting to use the command `bwrap` in Wayland terminal launched with a KDE shortcut (or children of it, whether it's `steam-run` or another terminal launched from it), will return the error:
```
bwrap: Unexpected capabilities but not setuid, old file caps config?
```
No matter the arguments (even `--help`).

The terminal must be launched with a KDE shortcut. And it must be on Wayland. You also must **not** have root access (not using `sudo`). It happens no way else.

### Steps to Reproduce
With Konsole:

- Place the following file in `$HOME/.config` (remove the .txt, it's there because GitHub forces it): [kglobalshortcutsrc.txt](https://github.com/NixOS/nixpkgs/files/9282272/kglobalshortcutsrc.txt);
- Start a Plasma Wayland session (the file must be already placed);
- Launch Konsole with `CTRL+ALT+T`.
- Enter `bwrap`.

### Additional context
It seems that something is causing `capget` to return a different value.
The error message comes from the function https://github.com/containers/bubblewrap/blob/main/bubblewrap.c#L853.

Look at the `strace` logs (line 174):

- Terminal launched with KDE shortcut: [bwrap-strace-fail.txt](https://github.com/NixOS/nixpkgs/files/9277353/bwrap-strace-fail.txt)
- Otherwise: [bwrap-strace-success.txt](https://github.com/NixOS/nixpkgs/files/9277354/bwrap-strace-success.txt)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.16-zen1, NixOS, 22.11 (Raccoon), 22.11.20220806.998bc5d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(martino): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185582
