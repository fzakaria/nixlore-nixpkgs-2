From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble running waydroid
Date: Sat, 27 Nov 2021 13:57:21 +0000
Message-ID: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My waydroid container is stuck in a crashing boot loop. 
`waydroid session start` outputs:
```
[14:45:39] Failed to add service waydroidusermonitor: -1
[14:45:39] Failed to add service waydroidclipboard: -1
```
And the logcat shows: https://gist.github.com/maralorn/6349368693468548a4f90b24938990ea (This get’s repeated about every 3 seconds.)

I a second terminal:
```
maralorn@zeus> waydroid show-full-ui
[14:56:20] Failed to get service waydroidplatform, trying again...
[14:56:21] Failed to get service waydroidplatform, trying again...
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `sudo rm -rf /var/lib/waydroid /home/.waydroid ~/waydroid ~/.share/waydroid ~/.local/share/applications/*aydroid* ~/.local/share/waydroid`.
2. I entered the following into my `configuration.nix`:
    ```
    boot.kernelPackages = pkgs.linuxPackages_xanmod;
    virtualisation.waydroid.enable = true;
    ```
3. `nixos-rebuild switch` and `reboot`.
4. Run `sudo waydroid init`
5. Run `sudo systemctl start waydroid-container`
6. Run `waydroid session start`.

### Expected behavior
The waydroid container to start successfully.

### Additional context
```
services.xserver.desktopManager.gnome.enable = true; # I run definitely on wayland.
boot.kernelParams = [ "amdgpu.cik_support=1" ];
boot.initrd.kernelModules = [ "amdgpu" ];
```
Channel: nixos-unstable, commit 73369f8d (from Nov 25).
`configuration.nix`: https://git.maralorn.de/nixos-config/tree/nixos/machines/zeus/configuration.nix

### Notify maintainers
@CajuM

### Metadata
```console
[maralorn@zeus:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/etc/nix-path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147596
