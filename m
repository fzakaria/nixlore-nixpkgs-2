From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Sat, 17 Dec 2022 23:00:40 +0000
Message-ID: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I’m using NixOS Unstable with Gnome (Wayland) and NVidia proprietary driver. In [my config](https://github.com/tfmoraes/nixoscfg/) I have enabled xdg-portal and since I use Gnome the xdg-portal used is the gnome one (xdg-desktop-portal-gnome). But when I log into Gnome Systemd tries to start xdg-desktop-portal-gnome but it fails with this error:
```console
$ journalctl --user -u xdg-desktop-portal-gnome.service -b
dez 17 19:50:57 watchmen systemd[2187]: Starting Portal service (GNOME implementation)...
dez 17 19:50:57 watchmen .xdg-desktop-po[2476]: cannot open display: 
dez 17 19:50:57 watchmen systemd[2187]: xdg-desktop-portal-gnome.service: Main process exited, code=exited, status=1/FAILURE
dez 17 19:50:57 watchmen systemd[2187]: xdg-desktop-portal-gnome.service: Failed with result 'exit-code'.
dez 17 19:50:57 watchmen systemd[2187]: Failed to start Portal service (GNOME implementation).
```
If I restart the xdg-desktop-portal-gnome:
```console
systemctl restart --user xdg-desktop-portal-gnome.service
```
It starts correctly:
```console
● xdg-desktop-portal-gnome.service - Portal service (GNOME implementation)
     Loaded: loaded (/etc/systemd/user/xdg-desktop-portal-gnome.service; static)
     Active: active (running) since Sat 2022-12-17 19:52:58 -03; 3min 13s ago
   Main PID: 4084 (.xdg-desktop-po)
      Tasks: 4 (limit: 57700)
     Memory: 8.1M
        CPU: 137ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/xdg-desktop-portal-gnome.service
             └─4084 /nix/store/qxsxkmsck793lhfl62qy5zarb7wymwxx-xdg-desktop-portal-gnome-43.1/libexec/xdg-desktop-portal-gnome

dez 17 19:52:58 watchmen systemd[2187]: Starting Portal service (GNOME implementation)...
dez 17 19:52:58 watchmen systemd[2187]: Started Portal service (GNOME implementation).
```
The problem is Firefox and other apps are taking a lot of time to start the first time. If I restart xdg-desktop-portal-gnome before start firefox the first time, it starts quickly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `xdg.portal.enable = true;`
2. Reboot
3. Log into gnome with wayland

### Expected behavior

`xdg-desktop-portal-gnome` start after loggin on gnome.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@NixOS/gnome

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 23.05 (Stoat), 23.05.20221216.757b822`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206630
