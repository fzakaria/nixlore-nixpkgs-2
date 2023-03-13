From: "affieuk" <affieuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cixtrix workspace app protection not installed
Date: Mon, 13 Mar 2023 04:53:35 +0000
Message-ID: <220940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220940
X-GitHub-Login: affieuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The app protection feature is not installed.

### Steps To Reproduce
1. \# configuration.nix
2. environment.systemPackages = with pkgs; [ cixtrix_workspace ];
3. nixos-rebuild switch # as root, if that makes a difference

### Expected behavior
app protection feature is enabled and where citrix session enforces the use of app protection the session is successful.

### Screenshots
![image](https://user-images.githubusercontent.com/19302338/224610363-b4ff4859-90d8-4044-8300-d222e5572ee4.png)

### Additional context
During `nixos-rebuild switch`, here is a snippet of the output.
```console
\nSelect a setup option:\n\n 1. Install Citrix Workspace app for Linux 23.2.0.10\n 2. Remove Citrix Workspace app for Linux 23.2.0.10\n 3. Quit Citrix Workspace app for Linux 23.2.0.10 setup\n
Enter option number 1-3 [1]: \nPlease enter the directory in which Citrix Workspace app for Linux is to be installed.\n[default -i /nix/store/w2qp0y2kmch3sqkfi812v7v96jw14p1q-citrix-workspace-23.2.0.10/opt/citrix-icaclient] \nor type "quit" to abandon the installation: \nThe parent directory -i /nix/store/w2qp0y2kmch3sqkfi812v7v96jw14p1q-citrix-workspace-23.2.0.10/opt does not exist.\nDo you want to create it? [default y]: \nYou have chosen to install Citrix Workspace app for Linux 23.2.0.10 in -i /nix/store/w2qp0y2kmch3sqkfi812v7v96jw14p1q-citrix-workspace-23.2.0.10/opt/citrix-icaclient.
\nThis is not the default location. You must set environment variable\nICAROOT to this location after installation has completed, for example:\n\nexport ICAROOT=-i "/nix/store/w2qp0y2kmch3sqkfi812v7v96jw14p1q-citrix-workspace-23.2.0.10/opt/citrix-icaclient"
\nProceed with installation? [default nWARNING: One of the prerequisites required for installation is not present- "libwebkit2gtk-4.0.so.37" not found. Citrix Workspace app (Self Service) may not work.\nDo you want to proceed with the installation..[default n]: 
Installation proceeding...
\nChecking available disk space ...
\n\tDisk space available 15665964 K \n\tDisk space required 422748 K
\n\nContinuing ...
Creating directory -i /nix/store/w2qp0y2kmch3sqkfi812v7v96jw14p1q-citrix-workspace-23.2.0.10/opt/citrix-icaclient
Core package...
Setting file permissions...
Failed to connect to bus: No medium found
Created symlink /build/tmp.4cdwlXX3by/.config/systemd/user/default.target.wants/ctxcwalogd.service → /build/tmp.4cdwlXX3by/.config/systemd/user/ctxcwalogd.service.
Unit /build/tmp.4cdwlXX3by/.config/systemd/user/ctxcwalogd.service is added as a dependency to a non-existent unit default.target.
Failed to connect to bus: No medium found
Integrating with browsers...
\nIntegration complete.
No GStreamer directories were found, skipping GStreamer integration.
linuxx64/hinst: line 1447: killall: command not found
You must have root privileges to install the app protection component.
USB support cannot be installed by non-root users. Run the installer as root to access this install option.
\nSelect a setup option:\n\n 1. Install Citrix Workspace app for Linux 23.2.0.10\n 2. Remove Citrix Workspace app for Linux 23.2.0.10\n 3. Quit Citrix Workspace app for Linux 23.2.0.10 setup\n
Enter option number 1-3 [3]: Quitting Citrix Workspace app for Linux 23.2.0.10 setup.
```

### Notify maintainers
@pmenke-de
@michaeladler

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.97, NixOS, 22.11 (Raccoon), 22.11.2999.a7cc81913bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220940
