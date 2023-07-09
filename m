From: "kaanyalova" <kaanyalova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `aseprite-unfree` breaks Gnome thumbnail generation for images
Date: Sun, 09 Jul 2023 21:45:53 +0000
Message-ID: <242540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242540
X-GitHub-Login: kaanyalova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `aseprite-unfree`
2. Thumnail generation fails

### Expected behavior
Thumbnails should generate.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
After installing `aseprite-unfree` i realised my thumbnails wasn't generating on nautilus. Launching Nautilus with `G_MESSAGES_DEBUG="all" NAUTILUS_DEBUG="Window" nautilus` shows that there is another thumbnailer other than the default one.
```console
(org.gnome.Nautilus:4654): GnomeDesktop-DEBUG: 00:10:26.458: About to launch script: bwrap --ro-bind /usr /usr --ro-bind-try /etc/ld.so.cache /etc/ld.so.cache --symlink /usr//bin /bin --symlink /usr//lib64 /lib64 --symlink /usr//lib /lib --symlink /usr//sbin /sbin --setenv GST_REGISTRY_1_0 /home/kaan/.cache/gnome-desktop-thumbnailer/gstreamer-1.0/gstreamer-1.0.registry --bind /home/kaan/.cache/gnome-desktop-thumbnailer/gstreamer-1.0 /home/kaan/.cache/gnome-desktop-thumbnailer/gstreamer-1.0 --ro-bind-try /etc/alternatives /etc/alternatives --proc /proc --dev /dev --chdir / --setenv GIO_USE_VFS local --unshare-all --die-with-parent --setenv G_MESSAGES_DEBUG all --bind /tmp/gnome-desktop-thumbnailer-Q1WX71 /tmp --ro-bind /home/kaan/Resimler/Ekran Görüntüleri/Ekran Görüntüsü - 2023-07-09 16-03-07.png /tmp/gnome-desktop-file-to-thumbnail.png --seccomp 32 aseprite-thumbnailer /tmp/gnome-desktop-file-to-thumbnail.png /tmp/gnome-desktop-thumbnailer.png 256 

(org.gnome.Nautilus:4654): GnomeDesktop-DEBUG: 00:10:26.464: Failed to launch script: bwrap: execvp aseprite-thumbnailer: No such file or directory
```
and it fails.

after searching for `.thumbnailer` files on`/nix/`
```console
➜  find /nix -name '*.thumbnailer'
/nix/store/mdpgdkckivdfgcaizw4w783yhvmc6078-nixpkgs/nixpkgs/pkgs/applications/graphics/nufraw/nufraw.thumbnailer
/nix/store/7hmiidfpnhr4yfyjgw082f3mjip7ggsx-source/pkgs/applications/graphics/nufraw/nufraw.thumbnailer
/nix/store/qz47cazqcwz5mjj32x7vfw837cjnm0qx-source/src/desktop/linux/gnome/aseprite.thumbnailer
/nix/store/s528fd9w3g6b3k9i1jzqs3vqr73bib7v-aseprite-1.2.16.3/share/thumbnailers/aseprite.thumbnailer
```
```console
➜  cat /nix/store/qz47cazqcwz5mjj32x7vfw837cjnm0qx-source/src/desktop/linux/gnome/aseprite.thumbnailer
[Thumbnailer Entry]
TryExec=aseprite-thumbnailer
Exec=aseprite-thumbnailer %i %o %s
MimeType=image/bmp;image/gif;image/jpeg;image/png;image/x-pcx;image/x-tga;image/vnd.microsoft.icon;video/x-flic;image/webp;image/x-aseprite;
```
the `aseprite.thumbnailer`  files  seems to conflict with Gnome's default `/usr/share/gdk-pixbuf-thumbnailer.thumbnailer` causing thumbnail generation to fail
```console
➜  cat /usr/share/thumbnailers/gdk-pixbuf-thumbnailer.thumbnailer 
[Thumbnailer Entry]
TryExec=/usr/bin/gdk-pixbuf-thumbnailer
Exec=/usr/bin/gdk-pixbuf-thumbnailer -s %s %u %o
MimeType=image/png;image/jpeg;image/bmp;image/x-bmp;image/x-MS-bmp;image/gif;image/x-icon;image/x-ico;image/x-win-bitmap;image/vnd.microsoft.icon;application/ico;image/ico;image/icon;text/ico;application/x-navi-animation;image/x-portable-anymap;image/x-portable-bitmap;image/x-portable-graymap;image/x-portable-pixmap;image/tiff;image/x-xpixmap;image/x-xbitmap;image/x-tga;image/x-icns;image/x-quicktime;image/qtif;


```
After removing aseprite and `~/.cache/thumbnails`  thumbnails generate as they should

### Notify maintainers
@orivej
@kyren

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (1.10 MiB download, 6.93 MiB unpacked):
  /nix/store/7xhrcm6a01qri8z2wa4lxzkpc2wfnagm-bash-interactive-5.2-p15
  /nix/store/a4q5glbxrskhibmhn59yqjfcid1i0h1y-nix-info
copying path '/nix/store/7xhrcm6a01qri8z2wa4lxzkpc2wfnagm-bash-interactive-5.2-p15' from 'https://cache.nixos.org'...
copying path '/nix/store/a4q5glbxrskhibmhn59yqjfcid1i0h1y-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.11-200.fc38.x86_64, Fedora Linux, 38 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242540
