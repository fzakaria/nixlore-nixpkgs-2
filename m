From: "volisoft" <volisoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minizinc IDE cannot start due to Qt error
Date: Thu, 28 Apr 2022 15:47:18 +0000
Message-ID: <170790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170790
X-GitHub-Login: volisoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Minizinc IDE could not be started throwing the following error:
```console
$ MiniZincIDE 
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `MiniZincIDE` in terminal

### Expected behavior
An application window is displayed.

### Screenshots
N/A

### Additional context
Add any other context about the problem here.

### Notify maintainers
@dtzWill @ttuegel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos-22.05pre338578.a2e281f5770"`
 - channels(dev): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

```console
$ echo $PATH
/run/wrappers/bin:/home/dev/.nix-profile/bin:/etc/profiles/per-user/dev/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/dev/.config/.emacs.d/bin
$ echo $QT_PLUGIN_PATH 
/home/dev/.nix-profile/lib/qt4/plugins:/home/dev/.nix-profile/lib/kde4/plugins:/etc/profiles/per-user/dev/lib/qt4/plugins:/etc/profiles/per-user/dev/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
```
Desktop manager: Xfce
Display manager: lightdm
Window manager: i3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170790
