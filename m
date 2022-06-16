From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PackageKit remounts /nix/store rw
Date: Thu, 16 Jun 2022 22:38:09 +0000
Message-ID: <177946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177946
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After setting up my new system with Gnome on NixOS unstable, I discovered that my `/nix/store` is writable. It appears to be due to Gnome. Plasma does not exhibit the same problem.

### Steps To Reproduce

1. Install NixOS with:
    ```
    xserver.enable = true;
    xserver.displayManager.gdm.enable = true;
    xserver.desktopManager.gnome.enable = true;
    services.packagekit.enable = true;
    ```
2. Boot the system with the added cmdline paramter `systemd.unit=multi-user.target` to boot without the GUI.
3. Run `mount | grep /nix/store` to observe the mount options for the `/nix/store` bind-mount before starting the GUI.
4. Run `systemctl start graphical.target` to start the GUI.
5. Run `mount | grep /nix/store` again to observe the mount options again.

### Expected behavior
The mount options before and after starting the GUI should both say that the `/nix/store` bind-mount has the `ro` option.

### Actual behavior
Instead, it is `ro` before the GUI is started, and `rw` after.

### Additional context
At first I thought it was odd that I could stop `display-manager.service`, remount `/nix/store` as `ro`, and start `graphical.target` again, and the store would remain `ro`. But I tried instead using `systemctl isolate multi-user.target` to stop anything that I may have been missing as well. After doing that, starting `graphical.target` did cause the store to go `rw`. So it appears there is a unit pulled in by `graphical.target` that *isn't* `display-manager.service` that is causing this. EDIT: That unit is packagekit.

Also, it doesn't matter if `/nix/store` is its own file system or if it's just on the root file system.

### Metadata

`nix-info -m`

- system: `"x86_64-linux"`
- host os: `Linux 5.15.46, NixOS, 22.11 (Raccoon), 22.11.20220615.b195759`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.9.1`
- nixpkgs: `/nix/store/lyv9kw3jv8dwp7lr5ik22k3w01rf24w2-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177946
