From: "rhasselbaum" <rhasselbaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Screen resize not working in QEMU/KVM Plasma guest
Date: Sat, 24 Jun 2023 00:06:23 +0000
Message-ID: <239490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239490
X-GitHub-Login: rhasselbaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running NixOS as a QEMU/KVM guest with KDE Plasma as the desktop environment, screen auto-resize does not work in `virt-manager`. This appears to be a Plasma-specific issue because the equivalent configuration works fine in GNOME.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create new VM in `virt-manager` with default video configuration (i.e. **Video -> Model -> Virtio** and default **Spice display** options).
1. Install NixOS into the VM with KDE Plasma as the desktop environment.
2. Update `configuration.nix` to add `spice-vdagent` to `environment.systemPackages`.
3. Update `configutation.nix`  to include:
```
services.spice-vdagentd.enable = true;
services.qemuGuest.enable = true;
```
4. Rebuild config and reboot.

### OBSERVE
1. In `virt-manager`, **View -> Scale Display -> Auto resize VM with window** is grayed out. It should not be.
2. Plasma desktop does not resize to fit display. It's a small box in the center of the VM wimdow.

### Expected behavior
1. In `virt-manager`, **View -> Scale Display -> Auto resize VM with window** should not be grayed out.
2. When **Auto resize VM with window** is selected, Plasma desktop should resize to fit display.

### Screenshots
N/A

### Additional context
This appears to be a Plasma-specific problem. If you repeat the same steps but choose GNOME as the desktop environment instead of Plasma, screen resize works correctly.

Also tried `plasmawayland` session. Same problem.

### Notify maintainers
N/A

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33, NixOS, 23.05 (Stoat), 23.05.997.ddf4688dc7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239490
