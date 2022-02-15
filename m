From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] virt-viewer: 9.0 -> 11.0
Date: Tue, 15 Feb 2022 00:45:35 +0000
Message-ID: <160074.patch.a6b058e0fac7@nixpkgs.nixlore.dev>
In-Reply-To: <160074@nixpkgs.nixlore.dev>
References: <160074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160074/commits/a6b058e0fac70144041029ba3e2de7e44efcecba
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virt-viewer/default.nix    | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
index a7f9c4c37639..29e05a069ce7 100644
--- a/pkgs/applications/virtualization/virt-viewer/default.nix
+++ b/pkgs/applications/virtualization/virt-viewer/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, bash-completion
 , fetchurl
 , gdbm ? null
 , glib
@@ -8,10 +9,14 @@
 , gtk3
 , intltool
 , libcap ? null
+, libgovirt
 , libvirt
 , libvirt-glib
 , libxml2
+, meson
+, ninja
 , pkg-config
+, python3
 , shared-mime-info
 , spice-gtk ? null
 , spice-protocol ? null
@@ -31,27 +36,32 @@ with lib;
 
 stdenv.mkDerivation rec {
   baseName = "virt-viewer";
-  version = "9.0";
+  version = "11.0";
   name = "${baseName}-${version}";
 
   src = fetchurl {
-    url = "http://virt-manager.org/download/sources/${baseName}/${name}.tar.gz";
-    sha256 = "09a83mzyn3b4nd7wpa659g1zf1fjbzb79rk968bz6k5xl21k7d4i";
+    url = "http://virt-manager.org/download/sources/${baseName}/${name}.tar.xz";
+    sha256 = "sha256-pD+iMlxMHHelyMmAZaww7wURohrJjlkPIjQIabrZq9A=";
   };
 
   nativeBuildInputs = [
     glib
     intltool
+    meson
+    ninja
     pkg-config
+    python3
     shared-mime-info
     wrapGAppsHook
   ];
 
   buildInputs = [
+    bash-completion
     glib
     gsettings-desktop-schemas
     gtk-vnc
     gtk3
+    libgovirt
     libvirt
     libvirt-glib
     libxml2
@@ -67,7 +77,10 @@ stdenv.mkDerivation rec {
   propagatedUserEnvPkgs = optional spiceSupport spice-gtk;
 
   strictDeps = true;
-  enableParallelBuilding = true;
+
+  postPatch = ''
+    patchShebangs build-aux/post_install.py
+  '';
 
   meta = {
     description = "A viewer for remote virtual machines";
