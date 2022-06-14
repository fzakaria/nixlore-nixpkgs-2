From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: treesheets: window-focus issue in i3
Date: Tue, 14 Jun 2022 22:49:20 +0000
Message-ID: <177696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177696
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Treesheets forces the main application window to be in focus at all times under [i3](https://i3wm.org/).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Log in to an i3 X session,
2. Open at least two windows of some unrelated applications (e.g. terminal emulators),
3. Make sure the workspace is in tabbed mode (i.e. not stacked or split),
4. Launch treesheets,
5. Try clicking the tab/title-bar for one of the other applications.
6. On multi-monitor setups, also try moving the mouse to the other monitor.

### Expected behavior
Able to switch between windows as normal.

### Screenshots
This screen capture first demonstrates trying to switch to another window on the same workspace, and then tries to move the mouse off the left side of the screen to the other display (not shown).
https://user-images.githubusercontent.com/2313201/173701466-ab6ac13e-08d9-4c51-9c8a-2179502413dd.mp4

### Additional context
Given the complexity of `wrapGAppsHook`, I decided this should be reported here rather than upstream.

### Notify maintainers
@obadz @AveryLychee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.11, NixOS, 22.11 (Raccoon), 22.11.20220608.e0169d7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177696
