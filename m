From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_telepathy-idle:_0.2.0_=E2=86=92_0.2.2?=
Date: Mon, 02 Nov 2020 08:39:19 +0000
Message-ID: <102449.patch.7e6338592bca@nixpkgs.nixlore.dev>
In-Reply-To: <102449@nixpkgs.nixlore.dev>
References: <102449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102449/commits/7e6338592bca854e9045740765e2f0bbd5383c80
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Update (switches to Meson and Python 3)
  https://github.com/TelepathyIM/telepathy-idle/blob/telepathy-idle-0.2.2/NEWS#L1-L38
* Enable tests
  * Had to disable twisted since two of those are failing on internal timeout.
* Move build time dependencies to nativeBuildInputs.
* Use pkg-config instead of pkgconfig alias
* Format the expression
* Correct the license (based on source code comments, some files are 2.1-only, others 2.1-or later).
---
 .../telepathy/idle/default.nix                | 59 ++++++++++++++++---
 1 file changed, 51 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telepathy/idle/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/idle/default.nix
index f3d1e6cfd750..23493a1a85b5 100644
--- a/pkgs/applications/networking/instant-messengers/telepathy/idle/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telepathy/idle/default.nix
@@ -1,25 +1,68 @@
-{ stdenv, fetchurl, glib, dconf, pkgconfig, dbus-glib, telepathy-glib, libxslt, makeWrapper }:
+{ stdenv
+, fetchurl
+, glib
+, dconf
+, meson
+, ninja
+, pkg-config
+, python3
+, dbus-glib
+, telepathy-glib
+, libxslt
+, makeWrapper
+}:
 
 stdenv.mkDerivation rec {
   pname = "telepathy-idle";
-  version = "0.2.0";
+  version = "0.2.2";
 
   src = fetchurl {
     url = "http://telepathy.freedesktop.org/releases/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "1argdzbif1vdmwp5vqbgkadq9ancjmgdm2ncp0qfckni715ss4rh";
+    sha256 = "0py1qdpd6w4i5r37wgpx6fw10rbdcqnhkp7507kwpd5hbxgf51w3";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ glib telepathy-glib dbus-glib libxslt telepathy-glib.python (stdenv.lib.getLib dconf) makeWrapper ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3 # for building GInterfaces
+    libxslt # for xsltproc
+    makeWrapper
+  ];
+
+  buildInputs = [
+    glib
+    telepathy-glib
+    dbus-glib
+  ];
+
+  # For twisted tests
+  # checkInputs = [
+  #   (python3.withPackages (pp: with pp; [
+  #     dbus-python
+
+  #     twisted
+  #     # Required by twisted
+  #     pygobject3
+  #     pyopenssl
+  #     service-identity
+  #   ]))
+  # ];
+
+  mesonFlags = [
+    "-Dtwisted_tests=false" # two of those are timing out
+  ];
 
   preFixup = ''
     wrapProgram "$out/libexec/telepathy-idle" \
       --prefix GIO_EXTRA_MODULES : "${stdenv.lib.getLib dconf}/lib/gio/modules"
   '';
 
-  meta = {
+  doCheck = true;
+
+  meta = with stdenv.lib; {
     description = "IRC connection manager for the Telepathy framework";
-    license = stdenv.lib.licenses.lgpl21;
-    platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.linux;
+    license = licenses.lgpl21Only; # some files are 2.1-only, others 2.1-or later
+    platforms = platforms.gnu ++ platforms.linux;
   };
 }
