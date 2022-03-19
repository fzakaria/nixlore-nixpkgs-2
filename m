From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgs.gjs` should be included automatically if screen auto rotation is required
Date: Sat, 19 Mar 2022 15:11:04 +0000
Message-ID: <164865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164865
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
On my ThinkPad x1-yoga the screen should be rotated accordingly when I rotate my laptop in real world based on the measurement of the accelerometer given that `hardwared.sensor.iio.enable` is set to be `true` on `gnome` desktop.

Previously I was using `gnome on Xorg` several months ago, everything is fine.

Then I switch to `wayland` (still `gnome`), the screen no long auto rotates.

Today I finally have time to debug it. By using `journal -f` I notice that it complains the command `gjs` is missing. Then I include it in `environment.systemPackages` and the screen rotation becomes OK.

### Steps To Reproduce
Steps to reproduce the behavior:
1. exclude `pkgs.gjs` from `environment.systemPackages`
2. rotate the laptop in real world
3. the screen orientation does not change.

### Expected behavior
A clear and concise description of what you expected to happen.
When rotating the laptop in the real world, the screen orientation should change accordingly.
And `pkgs.gjs` should be included in the `gnome` desktop.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.28, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164865
