From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-stable from NixOS 21.05 crashes on attach file etc
Date: Fri, 03 Sep 2021 02:07:40 +0000
Message-ID: <136538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136538
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In fact all operations which interact with the filesystem seem to be affected.  E.g. clicking the attachment button in Gmail.  Causes an immediate crash with this output:
```
(google-chrome:1361165): Gtk-WARNING **: 13:58:02.586: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/jr7an2zxi9x55rari51invl53n4jzb29-adwaita-icon-theme-3.38.0/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/jr7an2zxi9x55rari51invl53n4jzb29-adwaita-icon-theme-3.38.0/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Cannot exec gzip.
sys_waitpid() for gzip process failed.

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 
[1361202:1361221:0903/135803.605072:ERROR:broker_posix.cc(40)] Recvmsg error: Connection reset by peer (104)
[1361202:1361221:0903/135803.610431:ERROR:ssl_client_socket_impl.cc(962)] handshake failed; returned -1, SSL error code 1, net_error -3
[1361202:1361221:0903/135803.610535:ERROR:ssl_client_socket_impl.cc(962)] handshake failed; returned -1, SSL error code 1, net_error -3
Aborted (core dumped)
[1361202:1361221:0903/135803.611882:ERROR:ssl_client_socket_impl.cc(962)] handshake failed; returned -1, SSL error code 1, net_error -3
[1361202:1361221:0903/135803.611984:ERROR:ssl_client_socket_impl.cc(962)] handshake failed; returned -1, SSL error code 1, net_error -3
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run google-chrome-stable from command line (on NixOS 21.05)
2. Inside Gmail, click the attachment button
3. Note immediate crash, with the error message as given

### Expected behavior
Not crash, attach the file.

### Screenshots

n/a

### Additional context
Running NixOS 21.05, with minimal windowing environment based on Xmonad.

Also:
```
aji$ ls -l /nix/store/jr7an2zxi9x55rari51invl53n4jzb29-adwaita-icon-theme-3.38.0/share/icons/Adwaita/16x16/status/image-missing.png
-r--r--r-- 1 root root 565 Jan  1  1970 /nix/store/jr7an2zxi9x55rari51invl53n4jzb29-adwaita-icon-theme-3.38.0/share/icons/Adwaita/16x16/status/image-missing.png
aji$ sha256sum /nix/store/jr7an2zxi9x55rari51invl53n4jzb29-adwaita-icon-theme-3.38.0/share/icons/Adwaita/16x16/status/image-missing.png
3118bc4c0874f7f5cde88c98a60926d8c8aea2d3940f06bc8d9e08d0cc70e7f3  /nix/store/jr7an2zxi9x55rari51invl53n4jzb29-adwaita-icon-theme-3.38.0/share/icons/Adwaita/16x16/status/image-missing.png

aji$ type google-chrome-stable
google-chrome-stable is /home/sjg/.nix-profile/bin/google-chrome-stable
aji$ ls -l /home/sjg/.nix-profile/bin/google-chrome-stable
lrwxrwxrwx 1 root root 95 Jan  1  1970 /home/sjg/.nix-profile/bin/google-chrome-stable -> /nix/store/7ki45m54qwmpjlx2d6j2hkdx7j66c5yz-google-chrome-88.0.4324.96/bin/google-chrome-stable

aji$ type gzip
gzip is /nix/store/yjs1bznvb7vk89cc57yjs6npds4hyfbp-gzip-1.10/bin/gzip
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
aji$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.1987.16bf3980bfa (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(sjg): `"nixos-21.05.1987.16bf3980bfa"`
 - channels(root): `"nixos-21.05.1987.16bf3980bfa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136538
