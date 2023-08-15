From: "Halfarne" <Halfarne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron app (Obsidian) launches black screen
Date: Tue, 15 Aug 2023 07:44:46 +0000
Message-ID: <249287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249287
X-GitHub-Login: Halfarne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Obsidian app can't find some shared binaries in `/run/opengl-driver/lib/dri/`

### Steps To Reproduce
Steps to reproduce the behavior:
1. add obsidian to configuration.nix packages
2. add `hardware.nvidia.modesetting.enable = true;` to configuration.nix
3. launching obsidian:
```console
MESA-LOADER: failed to retrieve device information
MESA-LOADER: failed to open nvidia-drm: /run/opengl-driver/lib/dri/nvidia-drm_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: Permission denied (search paths /run/opengl-driver/lib/dri, suffix _dri)
2023-08-15 06:59:34 Success.
2023-08-15 06:59:34 Latest version is 1.3.7
2023-08-15 06:59:34 App is up to date.

```
### Expected behavior
When launching the obsidian it launches, but it shows only black screen

### Notify maintainers
@qbit

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.1-zen1, NixOS, 23.05 (Stoat), 23.05.2561.9607b9149c9d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(halfarne): `"nixos"`
 - channels(hm): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249287
