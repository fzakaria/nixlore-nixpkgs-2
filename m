From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request] Seahorse Nautilus extension
Date: Thu, 15 Dec 2022 18:26:51 +0000
Message-ID: <189671.c1353529468@nixpkgs.nixlore.dev>
In-Reply-To: <189671@nixpkgs.nixlore.dev>
References: <189671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189671#issuecomment-1353529468
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar  now I successfully had build using the following derivation, but there is nothing appears in nautilus, what did I miss ?
```nix
{ meson, python3, gtk3, gnupg, cmake, pkg-config, gnome, libcryptui, gcr, libnotify, gpgme, ninja, stdenv, fetchgit, lib }:
stdenv.mkDerivation rec {
  name = "seahorse-nautilus";
  version = "master";

  src = fetchgit {
    url = "https://gitlab.gnome.org/GNOME/seahorse-nautilus.git";
    sha256 = "sha256-n5Q6ciE/3o0FYraweZWDY5suvwG+SXU1pU05VxA68Ls=";
  };

#  src = ./.;

  nativeBuildInputs = [
    meson
    python3
    cmake
    pkg-config
    ninja
  ];

  buildInputs = [
    gtk3.dev
    gnupg
    gnome.nautilus.dev
    libcryptui
    gcr
    libnotify
    gpgme
  ];

  patches = [ ./gpg-version.patch ];

  postPatch = ''
    patchShebangs \
      meson/gpg_check_version.py
  '';

#  patchPhase = ''
#    patch -p1 < ./gpg-version.patch
#  '';

#  configurePhase = ''
#    cat $src/meson/gpg_check_version.py
#    meson build --prefix $out -D nautilus-ext-dir=$out/lib/nautilus/extensions-4
#    cat /build/seahorse-nautilus/build/meson-logs/meson-log.txt
#  '';

  mesonFlags = [
    "-D nautilus-ext-dir=${placeholder "out"}/lib/nautilus/extensions-4"
  ];

#  ConfigureFlags = [
#    "--prefix $out"
#    "-D nautilus-ext-dir=$out/lib/nautilus/extensions-4"
#  ];

#  buildPhase = ''
#    ninja -C build
#  '';

#  installPhase = ''
#    ninja -C build install
#  '';

  meta = with lib; {
    description = "An extension for Nautilus (also known as Files) which allows encryption and decryption of OpenPGP files using GnuPG.";
    homepage = "https://gitlab.gnome.org/GNOME/seahorse-nautilus";
    license = licenses.gpl2;
    platforms = platforms.linux;
    maintainers = teams.gnome.members;
  };
}
```
and the patch
```patch
diff --git a/meson/gpg_check_version.py b/meson/gpg_check_version.py
index 4f1ccaf..0b752d5 100755
--- a/meson/gpg_check_version.py
+++ b/meson/gpg_check_version.py
@@ -13,6 +13,7 @@ def parse_version(gpg_output):
 # For GPG, this means that the major and minor version should be equal;
 # for GPGME, this means only the major version should be equal.
 def check_version(gpg_version, accepted_version, is_gpgme = False):
+    gpg_version = gpg_version.split('-')[0]
     gpg_major, gpg_minor, gpg_micro = [int(ver) for ver in gpg_version.split('.', 2)]
     acc_major, acc_minor, acc_micro = [int(ver) for ver in accepted_version.split('.', 2)]
     if is_gpgme:
```
