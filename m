From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/47] deepin.go-dbus-factory: 0.9.0 -> 1.7.0.6
Date: Tue, 07 Jul 2020 19:36:07 +0000
Message-ID: <92625.patch.ff76b49f0745@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/ff76b49f0745540cc2b56c940a05c9a3706b6ec4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/go-dbus-factory/default.nix         | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/deepin/go-dbus-factory/default.nix b/pkgs/desktops/deepin/go-dbus-factory/default.nix
index 1c1afd9d099c..f9cb9c632e6e 100644
--- a/pkgs/desktops/deepin/go-dbus-factory/default.nix
+++ b/pkgs/desktops/deepin/go-dbus-factory/default.nix
@@ -5,27 +5,35 @@
 
 stdenv.mkDerivation rec {
   pname = "go-dbus-factory";
-  version = "0.9.0";
+  version = "1.7.0.6";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "06fqyad9f50gcjsjkh7929yyaprahdjhnd0dr4gl2797a7wysl3f";
+    sha256 = "1l37a1cr6hmddfin8aiarmqc4d4x4jrvpjwh8h9xqndaw8xhaivf";
   };
 
+  nativeBuildInputs = [
+    deepin.setupHook
+  ];
+
   makeFlags = [
-    "PREFIX=${placeholder "out"}"
+    "GOSITE_DIR=${placeholder "out"}/share/go"
   ];
 
   postPatch = ''
-    sed -i -e 's:/share/gocode:/share/go:' Makefile
+    searchHardCodedPaths  # debugging
+  '';
+
+  postFixup = ''
+    searchHardCodedPaths $out  # debugging
   '';
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
   meta = with stdenv.lib; {
-    description = "GoLang DBus factory for the Deepin Desktop Environment";
+    description = "Go DBus factory for the Deepin Desktop Environment";
     homepage = "https://github.com/linuxdeepin/go-dbus-factory";
     license = licenses.gpl3;
     platforms = platforms.linux;
