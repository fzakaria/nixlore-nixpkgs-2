From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apptainer Cannot open pixbuf loader module file
Date: Wed, 05 Apr 2023 15:02:56 +0000
Message-ID: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install apptainer
2. build apptainer with `gtk dialog` app
3. open `gtk dialog`
4. and get this error `(nw:1054484): GdkPixbuf-WARNING **: 22:46:39.437: Cannot open pixbuf loader module file '/nix/store/pc2pasl8bbb6ff5mf7vfjzpii2mvg996-gdk-pixbuf-loaders.cache': No such file or directory`

### Expected behavior
can open `gtk dialog` directly

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
apptainer exec -B /run wechat-web-devtools.sif /opt/apps/github.cytle.wechat-web-devtools/files/bin/wechat-devtools                   gdk-pixbuf 

(nw:1054484): Gtk-WARNING **: 22:46:35.594: Unknown key gtk-overlay-scrolling in /home/yswtrue/.config/gtk-3.0/settings.ini

(nw:1054484): GdkPixbuf-WARNING **: 22:46:35.598: Cannot open pixbuf loader module file '/nix/store/pc2pasl8bbb6ff5mf7vfjzpii2mvg996-gdk-pixbuf-loaders.cache': No such file or directory

This likely means that your installation is broken.
Try running the command
  gdk-pixbuf-query-loaders > /nix/store/pc2pasl8bbb6ff5mf7vfjzpii2mvg996-gdk-pixbuf-loaders.cache
to make things work again for the time being.
Gtk-Message: 22:46:35.615: Failed to load module "colorreload-gtk-module"
libva error: vaGetDriverNameByIndex() failed with unknown libva error, driver_name = (null)
[1054535:1054535:0405/224636.208233:ERROR:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
[1054540:1054543:0405/224637.055668:ERROR:cert_verify_proc_builtin.cc(559)] No net_fetcher for performing AIA chasing.

(nw:1054484): Gtk-WARNING **: 22:46:39.437: Could not find the icon 'user-home-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases

(nw:1054484): GdkPixbuf-WARNING **: 22:46:39.437: Cannot open pixbuf loader module file '/nix/store/pc2pasl8bbb6ff5mf7vfjzpii2mvg996-gdk-pixbuf-loaders.cache': No such file or directory

This likely means that your installation is broken.
Try running the command
  gdk-pixbuf-query-loaders > /nix/store/pc2pasl8bbb6ff5mf7vfjzpii2mvg996-gdk-pixbuf-loaders.cache
to make things work again for the time being.

(nw:1054484): Gtk-WARNING **: 22:46:39.437: Could not load a pixbuf from /org/gtk/libgtk/icons/16x16/status/image-missing.png.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../../../../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /org/gtk/libgtk/icons/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Cannot upload crash dump: cannot exec /usr/bin/wget

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 
fish: Job 1, 'apptainer exec -B /run wechat-w…' terminated by signal SIGABRT (Abort)
```
### Notify maintainers

@jbedo @ShamrockLee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230330.e3652e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/fb5ci6653i73gr10by36bxg2f5v69lwf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224828
