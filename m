From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging problem: bottles
Date: Sat, 02 Jan 2021 19:47:59 +0000
Message-ID: <108256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108256
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
`bottles` can manage multiple WINEPREFIXES and their settings/programs/… The v2 is a major revamp of the software.

**Metadata**

* homepage URL: https://usebottles.com/
* source URL: https://github.com/bottlesdevs/Bottles
* license: gpl3
* platforms: linux

**Comment**

I wanna contribute this package to nixpkgs, but I'm unsure about the right way to patch the LD library path.

The derivation works, the program compiles and executes sucessful. Creating a bottle results in an error like the following message:

```
2021-01-02 20:31:17 INFO: Creating the wineprefix …
/nix/store/4l7wsi6h6283194r6fqy1731qxlagq62-bash-4.4-p23/bin/sh: /home/belle/.local/share/bottles/runners/lutris-6.0-rc1-x86_64/bin/wine64: No such file or directory
```

Executing the binary `wine64` in the bottles folder results in this message:

```
Failed to execute process '/home/belle/.local/share/bottles/runners/lutris-6.0-rc1-x86_64/bin/wine64'. Reason:
The file '/home/belle/.local/share/bottles/runners/lutris-6.0-rc1-x86_64/bin/wine64' does not exist or could not be executed.
```

Further inspection results in the following error message:

```
$ /home/belle/.local/share/bottles/runners/lutris-6.0-rc1-x86_64/bin/wine64-preloader /home/belle/.local/share/bottles/runners/lutris-6.0-rc1-x86_64/bin/wine64
/lib64/ld-linux-x86-64.so.2: could not open
```

Obviously the binaries created through `bottles` must be patched, but I'm unsure about the best way to do it. Maybe someone here knows a clean way to do it.

**Nix file**

```
{ stdenv
, fetchurl
, python3Packages
, meson
, ninja
, pkgconfig
, itstool
, gettext
, gtk3
, python3
, glib
, gdk-pixbuf
, gobject-introspection
, gnome3
, gtksourceview4
, json-glib
, gspell
, gsettings-desktop-schemas
, desktop-file-utils
, wine
, libnotify
, wrapGAppsHook
}:

python3Packages.buildPythonApplication rec {
  pname = "bottles";
  version = "2.0.9.1";

  src = fetchurl {
    url = "https://github.com/bottlesdevs/${pname}/archive/${version}.tar.gz";
    sha256 = "0f3aqd2jyg81xsb71zx3ljzhk41jgn9pnw7mf9k80p213k4z0p40";
  };

  nativeBuildInputs = [
    meson
    ninja
    itstool
    gettext
    wrapGAppsHook
    gobject-introspection
  ];
  
  buildInputs = [
    glib
    gtk3
    json-glib
    gspell
    gobject-introspection
    gsettings-desktop-schemas
    desktop-file-utils
    gdk-pixbuf
    libnotify
    wine
  ];
  
  propagatedBuildInputs = with python3Packages; [
    pycairo
    pygobject3
    lxml
    dbus-python
    gst-python
    liblarch
  ];

  format = "other";
  strictDeps = false;
  doCheck = false;
  dontWrapGApps = true;
  
  preConfigure = ''
    substituteInPlace build-aux/meson/postinstall.py \
      --replace "'update-desktop-database'" \
                "'${desktop-file-utils}/bin/update-desktop-database'"
  '';
  
  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';

  postPatch = ''
    chmod +x build-aux/meson/postinstall.py
    patchShebangs build-aux/meson/postinstall.py
  '';

  passthru = {
    updateScript = gnome3.updateScript {
      packageName = pname;
    };
  };

  meta = with stdenv.lib; {
    description = "Easily manage wine prefix in a new way! (Run Windows software and games on Linux)";
    homepage = "https://github.com/bottlesdevs/Bottles";
    license = licenses.gpl3;
    maintainers = with maintainers; [ bloomvdomino ];
    platforms = platforms.linux;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108256
