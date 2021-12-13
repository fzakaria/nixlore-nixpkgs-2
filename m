From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: init at 0.8.0
Date: Mon, 13 Dec 2021 16:30:05 +0000
Message-ID: <138940.c992653405@nixpkgs.nixlore.dev>
In-Reply-To: <138940@nixpkgs.nixlore.dev>
References: <138940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940#issuecomment-992653405
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK3 has separate binary
It's lay on `${gtk3}/bin/broadwayd`
And it required since we have next warning on launch without any
```
WARNING:cambalache.cmb_view broadwayd not found, Gtk 3 workspace wont work.
WARNING:cambalache.cmb_view gtk4-broadwayd not found, Gtk 4 workspace wont work.
```
So next code works for me, and since I launch using `nix-shell` with `--pure` option, I think all essential included?
``` console
$ nix-shell -I nixpkgs=$NIXPKGS_GIT -p cambalache --pure --run cambalache
```
Same as
``` console
$ nix-shell -I nixpkgs=$NIXPKGS_GIT -p "cambalache.override{ useGTK4Broadwayd=true; }" --pure --run cambalache
```
My default.nix
``` nix
{ lib, stdenv, fetchFromGitLab
, meson, pkg-config, ninja
, python3
, appstream-glib , desktop-file-utils, shared-mime-info
, gobject-introspection, gtk3, gtk4
, wrapGAppsHook
, webkitgtk
, gnome, dconf
, useGTK3Broadwayd ? false
, useGTK4Broadwayd ? false
}:

python3.pkgs.buildPythonApplication rec {
  pname = "cambalache";
  version = "0.8.0";
  format = "other";
  strictDeps = false; # https://github.com/NixOS/nixpkgs/issues/56943

  src = fetchFromGitLab {
    domain = "gitlab.gnome.org";
    owner = "jpu";
    repo = pname;
    rev = version;
    sha256 = "05hf45v24l73fwv36bf90h6ksf6axvi8f4mddyq24x63w1yndhg9";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    appstream-glib
    desktop-file-utils
    gobject-introspection
    wrapGAppsHook
    shared-mime-info
  ];

  buildInputs = [
    gtk3
    gtk4
    webkitgtk
    gnome.adwaita-icon-theme
  ];

  propagatedBuildInputs = with python3.pkgs; [
    pygobject3
    lxml
  ];
  
  # Prevent double wrapping.
  dontWrapGApps = true;
  
  preFixup = ''
    # Let python wrapper use GNOME flags.
    makeWrapperArgs+=(
      # For gtk3 broadwayd
      ${ lib.optionalString useGTK3Broadwayd ''--prefix PATH : "${gtk3}/bin"''}
      # For gtk4-broadwayd
      ${ lib.optionalString useGTK4Broadwayd ''--prefix PATH : "${gtk4.dev}/bin"''}
      "''${gappsWrapperArgs[@]}"
    )
  '';

  postPatch = ''
    patchShebangs postinstall.py
    mkdir -p $out/bin
    ${ lib.optionalString (!useGTK3Broadwayd) "install ${gtk3}/bin/broadwayd $out/bin/"}
    ${ lib.optionalString (!useGTK4Broadwayd) "install ${gtk4.dev}/bin/gtk4-broadwayd $out/bin/"}
  '';

  meta = with lib; {
    description = "Cambalache is a new RAD tool for Gtk 4 and 3 with a clear MVC design and data model first philosophy.";
    homepage = "https://gitlab.gnome.org/jpu/cambalache";
    license = with licenses; [
      lgpl21Only # Cambalache
      gpl2Only # tools
    ];
    #platforms = stdenv.lib.platforms.linux;
    #maintainers = with maintainers; [ psydvl ];
  };
}
```
