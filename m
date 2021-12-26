From: "Andreas Schmid" <service@aaschmid.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdiff3: usable on darwin
Date: Sun, 26 Dec 2021 11:23:01 +0000
Message-ID: <152213.patch.2c8c6e82e538@nixpkgs.nixlore.dev>
In-Reply-To: <152213@nixpkgs.nixlore.dev>
References: <152213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152213/commits/2c8c6e82e53855a4d046885b3071c4528a99c310
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Andreas Schmid <service@aaschmid.de>
---
 pkgs/tools/text/kdiff3/default.nix | 76 ++++++++++++++++++++++++------
 1 file changed, 61 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/text/kdiff3/default.nix b/pkgs/tools/text/kdiff3/default.nix
index c230278c0a02..6c0724af6791 100644
--- a/pkgs/tools/text/kdiff3/default.nix
+++ b/pkgs/tools/text/kdiff3/default.nix
@@ -1,27 +1,73 @@
-{
-  mkDerivation, lib, fetchurl,
-  extra-cmake-modules, kdoctools, wrapGAppsHook,
-  kcrash, kconfig, kinit, kparts, kiconthemes
+{ stdenv
+, mkDerivation
+, lib
+, fetchurl
+, extra-cmake-modules
+, kdoctools
+, wrapGAppsHook
+, kcrash
+, kconfig
+, kinit
+, kparts
+, kiconthemes
+, undmg
 }:
 
-mkDerivation rec {
+let
   pname = "kdiff3";
   version = "1.8.5";
 
-  src = fetchurl {
-    url = "https://download.kde.org/stable/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-vJL30E6xI/nFbb4wR69nv3FSQPqZSHrB0czypF4IVME=";
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://download.kde.org/stable/${pname}/${pname}-${version}.tar.xz";
+      sha256 = "sha256-vJL30E6xI/nFbb4wR69nv3FSQPqZSHrB0czypF4IVME=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://download.kde.org/stable/${pname}/${pname}-${version}-macos-64.dmg";
+      name = "${pname}-${version}.dmg"; # required due to "No such file or directory" error otherwise
+      hash = "sha256-Fe7fbWjM0b6Kd7SLjtjrDm9/PIER8b5wkH1bwAATw18=";
+    };
   };
-
-  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
-
-  propagatedBuildInputs = [ kconfig kcrash kinit kparts kiconthemes ];
+  src = srcs.${stdenv.hostPlatform.system};
 
   meta = with lib; {
     homepage = "https://invent.kde.org/sdk/kdiff3";
     license = licenses.gpl2Plus;
     description = "Compares and merges 2 or 3 files or directories";
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = with platforms; linux;
+    maintainers = with maintainers; [ peterhoeg aaschmid ];
+    platforms = builtins.attrNames srcs;
+  };
+
+  linux = mkDerivation {
+    inherit pname version src meta;
+
+    nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
+
+    propagatedBuildInputs = [ kconfig kcrash kinit kparts kiconthemes ];
   };
-}
+
+  darwin = mkDerivation rec {
+    inherit pname version src meta;
+
+    sourceRoot = "${pname}.app"; # The image contains the .app and a symlink to /Applications.
+
+    depsBuildBuild = [ undmg ];
+
+    dontBuild = true;
+    dontWrapQtApps = true;
+    dontFixup = true; # fixes als `dylib` files which breaks kdiff3
+
+    passthru = {
+      binaryPath = "Applications/${sourceRoot}/Contents/MacOS/${pname}";
+    };
+
+    installPhase = ''
+      mkdir -p "$out/Applications/${sourceRoot}"
+      cp -ar . "$out/Applications/${sourceRoot}"
+      chmod a+x "$out/${passthru.binaryPath}"
+    '';
+ };
+in
+if stdenv.isLinux
+then linux
+else darwin
