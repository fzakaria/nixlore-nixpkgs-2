From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: regression for ozone/wayland
Date: Tue, 10 Aug 2021 08:26:58 +0000
Message-ID: <133331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133331
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am running Brave with with ozone/wayland (see https://github.com/NixOS/nixpkgs/pull/115961 for how to achieve that).

Brave 1.26.77 was fine, while 1.27.111 crashes with
```console
~ $ brave
[50906:50906:0810/101617.000661:ERROR:wayland_connection.cc(137)] Failed to load wayland client libraries.
[50906:50906:0810/101617.000693:FATAL:ozone_platform_wayland.cc(177)] Failed to initialize Wayland platform
[0810/101617.004152:ERROR:process_memory_range.cc(75)] read out of range
/nix/store/ffqf9ixahm2ml5zbnab7048sm7cik07x-brave-1.27.111/bin/.brave-wrapped: line 55: 50906 Trace/breakpoint trap   (core dumped) $HERE/brave $@ $USER_FLAGS
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. use Brave with Wayland (https://github.com/NixOS/nixpkgs/pull/115961)
2. have 1.27.111
3. try to run

### Expected behavior
Should start as Wayland client (I always check with `xeyes`)

### Additional context
I checked the underlying .deb package we are using. The only change in dependencies I could find was `| libgtk-4-1`. Replacing our `gtk3` with `gtk4` did not fix it. Here is the output where I observed that:
```console
~/Downloads/brave-deb $ dpkg-deb -I brave-browser_1.26.77_amd64.deb
 new Debian package, version 2.0.
 size 86624816 bytes: control archive=11580 bytes.
    1102 bytes,    13 lines      control
   19429 bytes,   499 lines   *  postinst             #!/bin/sh
   15466 bytes,   384 lines   *  postrm               #!/bin/sh
    1365 bytes,    42 lines   *  prerm                #!/bin/sh
 Package: brave-browser
 Version: 1.26.77
 Architecture: amd64
 Maintainer: Brave Software <support@brave.com>
 Installed-Size: 271215
 Pre-Depends: dpkg (>= 1.14.0)
 Depends: ca-certificates, fonts-liberation, libasound2 (>= 1.0.16), libatk-bridge2.0-0 (>= 2.5.3), libatk1.0-0 (>= 2.2.0), libatspi2.0-0 (>= 2.9.90), libc6 (>= 2.17), libcairo2 (>= 1.6.0), libcups2 (>= 1.4.0), libcurl3-gnutls | libcurl3-nss | libcurl4 | libcurl3, libdbus-1-3 (>= 1.5.12), libdrm2 (>= 2.4.38), libexpat1 (>= 2.0.1), libgbm1 (>= 8.1~0), libgcc1 (>= 1:3.3), libglib2.0-0 (>= 2.39.4), libgtk-3-0 (>= 3.9.10), libnspr4 (>= 2:4.9-2~), libnss3 (>= 2:3.22), libpango-1.0-0 (>= 1.14.0), libx11-6 (>= 2:1.4.99.1), libxcb1 (>= 1.9.2), libxcomposite1 (>= 1:0.4.4-1), libxdamage1 (>= 1:1.1), libxext6, libxfixes3, libxkbcommon0 (>= 0.4.1), libxrandr2, libxshmfence1, wget, xdg-utils (>= 1.0.2), brave-keyring
 Recommends: libu2f-udev, libvulkan1
 Provides: www-browser
 Section: web
 Priority: optional
 Description: The web browser from Brave
  Browse faster by blocking ads and trackers that violate your privacy and cost you time and money.
~/Downloads/brave-deb $ dpkg-deb -I brave-browser_1.27.111_amd64.deb
 new Debian package, version 2.0.
 size 90685840 bytes: control archive=11588 bytes.
    1116 bytes,    13 lines      control
   19429 bytes,   499 lines   *  postinst             #!/bin/sh
   15466 bytes,   384 lines   *  postrm               #!/bin/sh
    1365 bytes,    42 lines   *  prerm                #!/bin/sh
 Package: brave-browser
 Version: 1.27.111
 Architecture: amd64
 Maintainer: Brave Software <support@brave.com>
 Installed-Size: 274970
 Pre-Depends: dpkg (>= 1.14.0)
 Depends: ca-certificates, fonts-liberation, libasound2 (>= 1.0.16), libatk-bridge2.0-0 (>= 2.5.3), libatk1.0-0 (>= 2.2.0), libatspi2.0-0 (>= 2.9.90), libc6 (>= 2.17), libcairo2 (>= 1.6.0), libcups2 (>= 1.4.0), libcurl3-gnutls | libcurl3-nss | libcurl4 | libcurl3, libdbus-1-3 (>= 1.5.12), libdrm2 (>= 2.4.38), libexpat1 (>= 2.0.1), libgbm1 (>= 8.1~0), libgcc1 (>= 1:3.3), libglib2.0-0 (>= 2.39.4), libgtk-3-0 (>= 3.9.10) | libgtk-4-1, libnspr4 (>= 2:4.9-2~), libnss3 (>= 2:3.22), libpango-1.0-0 (>= 1.14.0), libx11-6 (>= 2:1.4.99.1), libxcb1 (>= 1.9.2), libxcomposite1 (>= 1:0.4.4-1), libxdamage1 (>= 1:1.1), libxext6, libxfixes3, libxkbcommon0 (>= 0.4.1), libxrandr2, libxshmfence1, wget, xdg-utils (>= 1.0.2), brave-keyring
 Recommends: libu2f-udev, libvulkan1
 Provides: www-browser
 Section: web
 Priority: optional
 Description: The web browser from Brave
  Browse faster by blocking ads and trackers that violate your privacy and cost you time and money.

```
### Notify maintainers
@r-ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ $ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wv1mbc34jaws00lyhgqr6aix5ql0c1r6-bash-interactive-4.4-p23-dev
copying path '/nix/store/wv1mbc34jaws00lyhgqr6aix5ql0c1r6-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.8, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(mh): `""`
 - channels(root): `""`
 - nixpkgs: `/home/mh/src/github.com/maxhille/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133331
