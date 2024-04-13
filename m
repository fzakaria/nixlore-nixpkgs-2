From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Add_Touch=C3=A9?=
Date: Sat, 13 Apr 2024 17:31:44 +0000
Message-ID: <212065.c2053709836@nixpkgs.nixlore.dev>
In-Reply-To: <212065@nixpkgs.nixlore.dev>
References: <212065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212065#issuecomment-2053709836
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build with this bad piece of code (i have tried stuff without understanding, i haven't cleaned it)

```nix
{ lib
, stdenv
, fetchFromGitHub
, meson
, ninja
, gjs
, nodePackages
, nodejs
, gobject-introspection
, desktop-file-utils
, appstream-glib
, pkg-config
, cmake
, xorg
, npmHooks
, buildNpmPackage
, python3
, gtk4
, gtk3
, glib
, wrapGAppsHook
, gsettings-desktop-schemas
, gettext
, gdk-pixbuf
, fetchpatch
, nix-update-script
, systemd
, libinput
, pugixml
, cairo
, gtk3-x11
, pcre
, pantheon
, webkitgtk
, gnome
, adw-gtk3
, adwaita-qt
}:

buildNpmPackage rec {
  pname = "touche";
  version = "2.0.11";

  src = fetchFromGitHub {
    owner = "JoseExposito";
    repo = "touche";
    rev = version;
    hash = "sha256-/6qDCFNUyBY4+mATjYhiCVBI5yvZpyBc9O91+02nO0Y=";
  };

  npmDepsHash = "sha256-vqhpmj/6VkgsKWt0FoZ7AJ73ChP7O8IO4OO0yE/Xcs4=";

  nativeBuildInputs = [
    meson
    ninja
    gjs
    gobject-introspection
    gsettings-desktop-schemas
    desktop-file-utils
    appstream-glib
    pkg-config
    cmake
    xorg.libX11
    python3
    gettext
    glib
    glib.dev
    gtk4
    gtk3
    gdk-pixbuf
    wrapGAppsHook
    adw-gtk3
    adwaita-qt
  ];

  buildInputs = [
    adwaita-qt
    adw-gtk3
    gnome.adwaita-icon-theme
    systemd
    libinput
    pugixml
    gettext
    cairo
    gtk4
    gjs
    glib
    webkitgtk
    glib.dev
    gtk3
    gtk3-x11
    pcre
    xorg.libX11
    python3
  ] ++ (with xorg; [
    libX11
    libXtst
    libXrandr
    libXi
    libXdmcp
    libpthreadstubs
    libxcb
  ]);

  preInstall = ''
    ls -l /build
    ls -l /build/source
    ls -l /build/source/bundle
    ls -l /build/source/bundle/scripts
    set -x
    ls -l /build/source/bundle/scripts/postinstall.py
    cat /build/source/bundle/scripts/postinstall.py
    # /build/source/bundle/scripts/postinstall.py
    # exit 1 # to see logs
  '';

  postPatch = ''
    patchShebangs bundle/scripts/postinstall.py
  '';

  postFixup = ''
    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.joseexposito.touche';" $out/bin/.com.github.joseexposito.touche-wrapped
    ln -s $out/bin/com.github.joseexposito.touche $out/bin/touche
  '';

  meta = {
    description = "The desktop application to configure Touchégg";
    homepage = "https://github.com/JoseExposito/touche";
    license = lib.licenses.gpl3Only;
    maintainers = [ ];
    mainProgram = "touche";
    platforms = lib.platforms.all;
  };
}
```

Then execute the program

```sh
com.github.joseexposito.touche
```

But crash with

```txt
(com.github.joseexposito.touche:2106459): Gjs-CRITICAL **: 19:26:56.837: JS ERROR: Error: Requiring Adw, version none: Typelib file for namespace 'Adw' (any version) not found
@webpack:///../src/not-installed-view/index.js?:24:9
../src/not-installed-view/index.js@resource:///com/github/joseexposito/touche/js/com.github.joseexposito.touche.js:338:1
__webpack_require__@resource:///com/github/joseexposito/touche/js/com.github.joseexposito.touche.js:1849:42
@webpack:///../src/app-window.js?:5:96
../src/app-window.js@resource:///com/github/joseexposito/touche/js/com.github.joseexposito.touche.js:30:1
__webpack_require__@resource:///com/github/joseexposito/touche/js/com.github.joseexposito.touche.js:1849:42
@webpack:///../src/index.js?:4:88
../src/index.js@resource:///com/github/joseexposito/touche/js/com.github.joseexposito.touche.js:140:1
__webpack_require__@resource:///com/github/joseexposito/touche/js/com.github.joseexposito.touche.js:1849:42
@resource:///com/github/joseexposito/touche/js/com.github.joseexposito.touche.js:1913:56
@resource:///com/github/joseexposito/touche/js/com.github.joseexposito.touche.js:1915:12
@/nix/store/asip1vlwdfmky2bxrgmwqinqfjs7khg6-touche-2.0.11/bin/.com.github.joseexposito.touche-wrapped:12:1


(com.github.joseexposito.touche:2106459): Gjs-CRITICAL **: 19:26:56.837: Script /nix/store/asip1vlwdfmky2bxrgmwqinqfjs7khg6-touche-2.0.11/bin/.com.github.joseexposito.touche-wrapped threw an exception
```

I give up

I hope someone more competent than me will succeed
