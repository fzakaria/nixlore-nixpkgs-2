From: "k1mbl3" <k1mbl3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Distrobox and GUI apps
Date: Mon, 02 Jan 2023 22:23:42 +0000
Message-ID: <208817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208817
X-GitHub-Login: k1mbl3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that distrobox is failing to get access to the host's display

```
k1mbl3@main:~$ steam 
steam.sh[214411]: Running Steam on fedora 36 64-bit
steam.sh[214411]: STEAM_RUNTIME is enabled automatically
setup.sh[214484]: Updating Steam runtime environment...
No protocol specified

(zenity:214492): Gtk-WARNING **: 19:04:43.013: cannot open display: :0.0
```
```
k1mbl3@main:~$ xterm
No protocol specified
xterm: Xt error: Can't open display: :0.0
```
```
k1mbl3@distrobox-LKzkeccip8:~$ dolphin 
No protocol specified
qt.qpa.xcb: could not connect to display :0.0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, xcb.

Aborted (core dumped)
```
```
k1mbl3@distrobox-UINYSTzj7R:~$ gnome-terminal
No protocol specified
# Failed to parse arguments: Cannot open display: 
```
Versions:
```
k1mbl3@nixos:~$ docker --version
Docker version 20.10.21, build v20.10.21
k1mbl3@nixos:~$ distrobox --version
distrobox: 1.4.1
k1mbl3@nixos:~$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 22.11 (Raccoon), 22.11.1105.9898811c658`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208817
