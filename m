From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacman: 5.2.2 -> 6.0.1
Date: Tue, 14 Jun 2022 10:51:11 +0000
Message-ID: <177630.patch.86e6bcbb141a@nixpkgs.nixlore.dev>
In-Reply-To: <177630@nixpkgs.nixlore.dev>
References: <177630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177630/commits/86e6bcbb141a3a4f84e3288c29e62e1f96452d66
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/pacman/default.nix     | 29 +++++++++----------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
index 48fa91c7966b..814907c823d9 100644
--- a/pkgs/tools/package-management/pacman/default.nix
+++ b/pkgs/tools/package-management/pacman/default.nix
@@ -1,34 +1,31 @@
-{ stdenv, lib, fetchurl, pkg-config, m4, perl, libarchive, openssl, zlib, bzip2,
-xz, curl, runtimeShell }:
+{ stdenv, lib, fetchurl, pkg-config, libarchive, openssl, bash,
+curl, runtimeShell, meson, python3, gpgme, asciidoc, coreutils, ninja, perl}:
 
 stdenv.mkDerivation rec {
   pname = "pacman";
-  version = "5.2.2";
+  version = "6.0.1";
 
   src = fetchurl {
-    url = "https://sources.archlinux.org/other/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "1829jcc300fxidr3cahx5kpnxkpg500daqgn2782hg5m5ygil85v";
+    url = "https://sources.archlinux.org/other/${pname}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-DbYUVuVqpJ4mDokcCwJb4hAxnmKxVSHynT6TsA079zE=";
   };
 
   enableParallelBuilding = true;
 
-  configureFlags = [
-    # trying to build docs fails with a2x errors, unable to fix through asciidoc
-    "--disable-doc"
-
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    "--with-scriptlet-shell=${runtimeShell}"
-  ];
+  postPatch = ''
+    substituteInPlace doc/meson.build --replace "/bin/true" "${coreutils}/bin/true"
+    sed -i '/add_install_script.*mkdir.*DESTDIR/d' meson.build
+  '';
 
-  installFlags = [ "sysconfdir=${placeholder "out"}/etc" ];
+  mesonFlags = ["-Dsysconfdir=${placeholder "out"}/etc" "-Dscriptlet-shell=${bash}/bin/bash"];
 
-  nativeBuildInputs = [ pkg-config m4 ];
-  buildInputs = [ curl perl libarchive openssl zlib bzip2 xz ];
+  nativeBuildInputs = [ pkg-config meson python3 asciidoc ninja ];
+  buildInputs = [ curl libarchive openssl gpgme perl ];
 
   postFixup = ''
     substituteInPlace $out/bin/repo-add \
       --replace bsdtar "${libarchive}/bin/bsdtar"
+    patchShebangs $out/share/makepkg/* $out/bin/makepkg
   '';
 
   meta = with lib; {
