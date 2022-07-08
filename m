From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM: Plasma Wayland session starts on the same TTY
Date: Fri, 08 Jul 2022 14:40:07 +0000
Message-ID: <180727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180727
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When SDDM launches a Plasma Wayland session, it is supposed to launch it on a separate TTY to avoid certain problems. https://github.com/sddm/sddm/issues/1409
However, this is not done (on my end, they are both on TTY 7).
One of the issues caused by this is, for example, if you change TTY during the Plasma Wayland session, when returning the desktop is unusable (it's completely black, with only the cursor being in a cross form. This should be the behavior when selecting the TTY where SDDM is, but since they are both and same TTY...). This doesn't happen when Plasma Wayland is launched via TTY (`dbus-run-session startplasma-wayland`).
I didn't test whether this issue happens only on SDDM specifically.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable SDDM and Plasma.
2. Launch Plasma Wayland from SDDM.
3. Both are on the same TTY.

### Expected behavior
They should be on different TTYs.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.9-zen1, NixOS, 22.11 (Raccoon), 22.11pre390234.2770cc0b1e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180727
