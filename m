From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop crashes on native wayland
Date: Sun, 12 Sep 2021 13:47:16 +0000
Message-ID: <137530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137530
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
element-desktop crashes on native Wayland (wlroots/Sway) on latest nixos-unstable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run Sway version 1.6
2. Run `nix run nixpkgs#element-desktop -- --enable-features=UseOzonePlatform --ozone-platform=wayland`
3. Observe SIGTRAP signal.

The same happens when using `pkgs.element-desktop.override { useWayland = true; }`

### Expected behavior
`element-desktop` should run fine with the Wayland flags (as it did before iirc)

### Notify maintainers
@ma27 @pacien @fadenb @mguentner @ekleog @ralith @mjlbach

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.2, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-21.11pre291991.ea7d4aa9b82"`
 - channels(malte): `"nixos-21.11pre313915.bbbe2b35f73"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: element-desktop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137530
