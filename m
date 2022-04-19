From: "Millrocious" <Millrocious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome web (epiphany) on gtk4 from source build fails
Date: Tue, 19 Apr 2022 14:57:06 +0000
Message-ID: <169339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169339
X-GitHub-Login: Millrocious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Gnome web (epiphany) on gtk4 from source build fails

output:
```
this derivation will be built:
  /nix/store/9mbdhad6rafirnmh65fjkp8vjn9z38q5-epiphany-43.drv
building '/nix/store/9mbdhad6rafirnmh65fjkp8vjn9z38q5-epiphany-43.drv'...
unpacking sources
unpacking source archive /nix/store/8vdj6lbkrnw0xakxzjifq2khk8bk066s-epiphany-wip-exalm-gtk4.tar.gz
source root is epiphany-wip-exalm-gtk4
setting SOURCE_DATE_EPOCH to timestamp 1649764684 of file epiphany-wip-exalm-gtk4/third-party/readability/reader.css
patching sources
patching script interpreter paths in post_install.py
post_install.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/kwp97hvzh4dff613a4vhpbl6yblavshb-python3-3.9.11/bin/python3"
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43/lib --libexecdir=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43/libexec         --bindir=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43/bin --sbindir=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43/sbin         --includedir=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43/include         --mandir=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43/share/man --infodir=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43/share/info         --localedir=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/b9033231xbmvxx0hz9gkl2ni0fn3aywl-epiphany-43 -Dunit_tests=disabled 
The Meson build system
Version: 0.57.1
Source dir: /build/epiphany-wip-exalm-gtk4
Build dir: /build/epiphany-wip-exalm-gtk4/build
Build type: native build
Project name: epiphany
Project version: 42.beta
C compiler for the host machine: gcc (gcc 10.3.0 "gcc (GCC) 10.3.0")
C linker for the host machine: gcc ld.bfd 2.35.2
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: /nix/store/00ipmxm9k10lqjklrb2rbsjgkg1bsx7c-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency iso-codes found: YES 4.6.0
Run-time dependency cairo found: YES 1.16.0
Found CMake: /nix/store/ilykjpp6m7brss45clmp2dxmlknvb2m4-cmake-3.21.2/bin/cmake (3.21.2)
Run-time dependency gcr-4-gtk4 found: NO (tried pkgconfig and cmake)

meson.build:81:0: ERROR: Dependency "gcr-4-gtk4" not found, tried pkgconfig and cmake

A full log can be found at /build/epiphany-wip-exalm-gtk4/build/meson-logs/meson-log.txt
error: builder for '/nix/store/9mbdhad6rafirnmh65fjkp8vjn9z38q5-epiphany-43.drv' failed with exit code 1;
       last 10 log lines:
       > Host machine cpu: x86_64
       > Found pkg-config: /nix/store/00ipmxm9k10lqjklrb2rbsjgkg1bsx7c-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
       > Run-time dependency iso-codes found: YES 4.6.0
       > Run-time dependency cairo found: YES 1.16.0
       > Found CMake: /nix/store/ilykjpp6m7brss45clmp2dxmlknvb2m4-cmake-3.21.2/bin/cmake (3.21.2)
       > Run-time dependency gcr-4-gtk4 found: NO (tried pkgconfig and cmake)
       >
       > meson.build:81:0: ERROR: Dependency "gcr-4-gtk4" not found, tried pkgconfig and cmake
       >
       > A full log can be found at /build/epiphany-wip-exalm-gtk4/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/9mbdhad6rafirnmh65fjkp8vjn9z38q5-epiphany-43.drv'.

```
## The package.nix:
```
{ lib
, stdenv
, meson
, ninja
, gettext
, fetchurl
, fetchpatch
, pkg-config
, gtk4
, glib
, icu
, cmake
, wrapGAppsHook
, gnome
, libxml2
, libxslt
, itstool
, webkitgtk
, libsoup
, glib-networking
, libsecret
, libnotify
, libarchive
, p11-kit
, sqlite
, gcr
, isocodes
, desktop-file-utils
, python3
, nettle
, gdk-pixbuf
, gst_all_1
, json-glib
, libdazzle
, libhandy
, buildPackages
, withPantheon ? false
}:

stdenv.mkDerivation rec {
  pname = "epiphany";
  version = "43";

  src = fetchurl {
    url = "https://gitlab.gnome.org/GNOME/epiphany/-/archive/wip/exalm/gtk4/epiphany-wip-exalm-gtk4.tar.gz";
    sha256 = "sha256-VFj/G6f91HWJl2vLSKsJX5hS1ukXPLrTVID94q1WBbM=";
  };

  patches = lib.optionals withPantheon [
    # Pantheon specific patches for epiphany
    # https://github.com/elementary/browser
    #
    # Patch to unlink nav buttons
    # https://github.com/elementary/browser/pull/18
    (fetchpatch {
      url = "https://raw.githubusercontent.com/elementary/browser/cc17559a7ac6effe593712b4f3d0bbefde6e3b62/navigation-buttons.patch";
      sha256 = "sha256-G1/JUjn/8DyO9sgL/5Kq205KbTOs4EMi4Vf3cJ8FHXU=";
    })
  ];

  nativeBuildInputs = [
    desktop-file-utils
    gettext
    itstool
    libxslt
    gcr
    meson
    cmake
    ninja
    pkg-config
    python3
    wrapGAppsHook
    buildPackages.glib
    buildPackages.gtk3
  ];

  buildInputs = [
    gdk-pixbuf
    glib
    gst_all_1.gst-libav
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-ugly
    gst_all_1.gstreamer
    gtk4
    icu
    isocodes
    json-glib
    libdazzle
    libhandy
    libnotify
    libarchive
    libsecret
    libsoup
    libxml2
    nettle
    p11-kit
    sqlite
    webkitgtk
  ];

  # Tests need an X display
  mesonFlags = [
    "-Dunit_tests=disabled"
  ];

  postPatch = ''
    chmod +x post_install.py # patchShebangs requires executable file
    patchShebangs post_install.py
  '';

  passthru = {
    updateScript = gnome.updateScript {
      packageName = pname;
    };
  };

  meta = with lib; {
    homepage = "https://wiki.gnome.org/Apps/Epiphany";
    description = "WebKit based web browser for GNOME";
    maintainers = teams.gnome.members ++ teams.pantheon.members;
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
  };
}

```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169339
