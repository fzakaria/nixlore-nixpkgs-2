From: "Millrocious" <Millrocious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome web (epiphany) on gtk4 from source build fails
Date: Wed, 20 Apr 2022 08:38:16 +0000
Message-ID: <169339.c1103624473@nixpkgs.nixlore.dev>
In-Reply-To: <169339@nixpkgs.nixlore.dev>
References: <169339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169339#issuecomment-1103624473
X-GitHub-Login: Millrocious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i have this package for gcr
```
{ lib, stdenv
, fetchurl
, fetchpatch
, pkg-config
, meson
, ninja
, gettext
, gnupg
, p11-kit
, glib
, libgcrypt
, libtasn1
, gtk4
, pango
, libsecret
, openssh
, systemd
, gobject-introspection
, wrapGAppsHook
, libxslt
, vala
, gnome
, python3
, shared-mime-info
}:

stdenv.mkDerivation rec {
  pname = "gcr-4-gtk4";

  src = fetchurl {
    url = "https://gitlab.gnome.org/GNOME/gcr/-/archive/master/gcr-master.tar.gz";
	sha256 = lib.fakeSha256;
  };

  patches = [
# Pull upstream fix for meson-0.60:
    #  https://gitlab.gnome.org/GNOME/gcr/-/merge_requests/81
    (fetchpatch {
      name = "meson-0.60.patch";
      url = "https://gitlab.gnome.org/GNOME/gcr/-/commit/b3ca1d02bb0148ca787ac4aead164d7c8ce2c4d8.patch";
      sha256 = "15gwxkcm5q5p87p5lrqwgykpzx5gmk179xd3481yak93yhbvy165";
    })
  ];

  nativeBuildInputs = [
    pkg-config
    meson
    python3
    ninja
    gettext
    gobject-introspection
    libxslt
    wrapGAppsHook
    vala
    shared-mime-info
  ];

  buildInputs = [
    gnupg
    libgcrypt
    libtasn1
    pango
    libsecret
    openssh
    systemd
  ];

  propagatedBuildInputs = [
    glib
    gtk4
    p11-kit
  ];

  checkInputs = [
    python3
  ];

  mesonFlags = [
    "-Dgtk_doc=false"
    # We are still using ssh-agent from gnome-keyring.
    # https://github.com/NixOS/nixpkgs/issues/140824
    "-Dssh_agent=false"
  ];

  doCheck = false; # fails 21 out of 603 tests, needs dbus daemon

  PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";

  postPatch = ''
    patchShebangs build/ gcr/fixtures/
    chmod +x meson_post_install.py
    patchShebangs meson_post_install.py
  '';

  passthru = {
    updateScript = gnome.updateScript {
      packageName = pname;
    };
  };

  meta = with lib; {
    platforms = platforms.unix;
    maintainers = teams.gnome.members;
    description = "GNOME crypto services (daemon and tools)";
    homepage = "https://gitlab.gnome.org/GNOME/gcr";
    license = licenses.lgpl2Plus;

    longDescription = ''
      GCR is a library for displaying certificates, and crypto UI, accessing
      key stores. It also provides the viewer for crypto files on the GNOME
      desktop.
      GCK is a library for accessing PKCS#11 modules like smart cards, in a
      (G)object oriented way.
    '';
  };
}

```
But when i type ```nix-build -E 'with import <nixos-unstable> {}; callPackage ./gcr4.nix {}'``` command, i have this issue:
```error: derivation name missing```
if i simply use ```nix-build``` command i have this:
```
error: cannot evaluate a function that has an argument without a value ('wrapGAppsHook')

       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/#ss-functions.

       at /home/eog/tmp/gnome-epiphany/gcr/gcr4.nix:19:3:

           18| , gobject-introspection
           19| , wrapGAppsHook
             |   ^
           20| , libxslt
```
