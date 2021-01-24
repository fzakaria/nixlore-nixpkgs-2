From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: add filmulator
Date: Sun, 24 Jan 2021 12:30:19 +0000
Message-ID: <110684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110684
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Simplified raw editing with the power of film.

**Metadata**

* homepage URL: https://filmulator.org
* source URL: https://github.com/CarVac/filmulator-gui
* license: gpl3+
* platforms: unix

**WIP incomplete derivation**
```patch
commit 5a0ea1aff036070aa1154b9b1469de12b154fffd
Author: Ben Siraphob <bensiraphob@gmail.com>
Date:   Sun Jan 24 15:50:19 2021 +0700

    filmulator: init at 0.11.0

diff --git a/pkgs/applications/graphics/filmulator/default.nix b/pkgs/applications/graphics/filmulator/default.nix
new file mode 100644
index 00000000000..0bfa10b21f0
--- /dev/null
+++ b/pkgs/applications/graphics/filmulator/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, qtbase, libtiff, libjpeg,
+  qtquickcontrols, libraw, curl, libarchive, librtprocess }:
+
+stdenv.mkDerivation rec {
+  pname = "filmulator";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "CarVac";
+    repo = "filmulator-gui";
+    rev = "v${version}";
+    sha256 = "0gdw4mxawh8lh4yvq521h3skjc46fpb0wvycy4sl2cm560d26sy6";
+  };
+
+  sourceRoot = "source/filmulator-gui";
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ libtiff curl libarchive qtbase qtquickcontrols librtprocess ];
+
+  meta = with lib; {
+    description = "Simplified raw editing with the power of film";
+    homepage = "https://filmulator.org";
+
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80f893ac8ec..0a78f5739bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22027,6 +22027,8 @@ in
 
   filezilla = callPackage ../applications/networking/ftp/filezilla { };
 
+  filmulator = libsForQt515.callPackage ../applications/graphics/filmulator { };
+
   firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {
     callPackage = pkgs.newScope {
       inherit (rustPackages) cargo rustc;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110684
