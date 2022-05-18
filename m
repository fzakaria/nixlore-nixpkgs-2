From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joystickwake: doesn't work on default Plasma Wayland installation (qdbus not in PATH)
Date: Wed, 18 May 2022 23:07:52 +0000
Message-ID: <173544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173544
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`joystickwake`, an application that simulates user input to keep the screen awake when pressing gamepad buttons, relies on `qdbus` on Plasma Wayland to do this. However, `qdbus` isn't installed (or at least, it's not in `PATH`) with a default Plasma installation, making `joystickwake` not work:
```
INFO KDE waker is unavailable: [Errno 2] No such file or directory: 'qdbus'
```
(Among other errors)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Plasma (`services.xserver.desktopManager.plasma5.enable = true;`), without "installing" `qdbus`;
2. Start a Plasma Wayland session;
3. Run `joystickwake --loglevel info`;
4. You'll see the error message, and the program won't work.

### Expected behavior
There is no error message and the program works (which is what happens by installing `qdbus`).

### Additional information
I don't know if the best solution is to add `qdbus` to Plasma or to `joystickwake`. I'd vote for the former, since (if I'm not wrong), `qttools` is already installed with Plasma, it's just not in PATH, and I don't see the harm in being there. Still, that's why I opened an issue.
By the way, `qdbus` can't be installed "alone". NixOS says:
```
The program 'qdbus' is not in your PATH. It is provided by several packages.
You can make it available in an ephemeral shell by typing one of the following:
  nix-shell -p libsForQt5.full
  nix-shell -p libsForQt5.qt5.qttools
  nix-shell -p libsForQt512.full
  nix-shell -p libsForQt512.qt5.qttools
  nix-shell -p libsForQt514.qt5.qttools
  nix-shell -p qt4
  nix-shell -p qt48Full
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7-zen1, NixOS, 22.05 (Quokka), 22.05pre377574.fb222e00868`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - channels(<redacted>): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173544
