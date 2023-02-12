From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway does not start with WLR_RENDERER=vulkan on Nvidia
Date: Sun, 12 Feb 2023 14:47:59 +0000
Message-ID: <216002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216002
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With `WLR_RENDERER=vulkan` and Nvidia proprietary drivers, sway terminates with the ERROR_LAYER_NOT_PRESENT error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use NVidia proprietary driver
2. Add `WLR_RENDERER=vulkan` to session variables
3. Try to run sway

### Expected behavior
Sway should run with Vulkan as renderer.

### Additional context
Using Sway with OpenGL renderer results in flickering. To fix that, Hyprland Wiki [suggests to patch wlroots](https://wiki.hyprland.org/Nvidia/#fixing-random-flickering-method-1). But the vulkan renderer should be a more principled solution for this kind of issues.

### Notify maintainers

@primeos @synthetica 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10, NixOS, 23.05 (Stoat), 23.05.20230209.724bfc0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216002
