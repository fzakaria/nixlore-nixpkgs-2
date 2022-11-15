From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `xdg-screensaver suspend` doesn't work
Date: Tue, 15 Nov 2022 17:09:40 +0000
Message-ID: <201346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201346
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`xdg-screensaver suspend $window_id` is a command that suspends the screensaver and monitor power management as long as the window specified exists, or until `xdg-screensaver resume $window_id`.
Problem is, none of that works: the screensaver continues doing its work as if you never ran any command.
Tested on Plasma X11.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open an X11 session (I don't know if it is supposed to work in Wayland in the first place)
2. Run in Bash `window_id=$(xwininfo | grep "Window id" | cut -d " " -f 4)`
3. Click the terminal window
4. Run `xdg-screensaver suspend $window_id`

### Expected behavior
The screensaver should stop activating. In Plasma, specifically, the battery widget should show that something is preventing the screensaver.

### Additional context
[I was trying to package `caffeine`](https://github.com/SuperSamus/nixpkgs/tree/caffeine), which relies on `xdg-screensaver`.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-zen1, NixOS, 22.11 (Raccoon), 22.11.20221112.d8f2c4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201346
