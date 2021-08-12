From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] stm32flash: move the directory to pkgs/development/embedded/stm32/
Date: Thu, 12 Aug 2021 19:02:20 +0000
Message-ID: <133653.patch.4c16ff4e4a09@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/4c16ff4e4a09ab13cccecbe081e21822b250b835
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/stm32/stm32flash/default.nix     | 27 +++++++++++++++++++
 .../tools/misc/stm32flash/default.nix         | 27 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 28 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/embedded/stm32/stm32flash/default.nix
 delete mode 100644 pkgs/development/tools/misc/stm32flash/default.nix

diff --git a/pkgs/development/embedded/stm32/stm32flash/default.nix b/pkgs/development/embedded/stm32/stm32flash/default.nix
new file mode 100644
index 000000000000..bc33d417f885
--- /dev/null
+++ b/pkgs/development/embedded/stm32/stm32flash/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "stm32flash";
+  version = "0.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "01p396daqw3zh6nijffbfbwyqza33bi2k4q3m5yjzs02xwi99alp";
+  };
+
+  buildFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  installPhase = ''
+    # Manually copy, make install copies to /usr/local/bin
+    mkdir -pv $out/bin/
+    cp stm32flash $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "Open source flash program for the STM32 ARM processors using the ST bootloader";
+    homepage = "https://sourceforge.net/projects/stm32flash/";
+    license = lib.licenses.gpl2;
+    platforms = platforms.all; # Should work on all platforms
+    maintainers = with maintainers; [ elitak ];
+  };
+}
diff --git a/pkgs/development/tools/misc/stm32flash/default.nix b/pkgs/development/tools/misc/stm32flash/default.nix
deleted file mode 100644
index bc33d417f885..000000000000
--- a/pkgs/development/tools/misc/stm32flash/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "stm32flash";
-  version = "0.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "01p396daqw3zh6nijffbfbwyqza33bi2k4q3m5yjzs02xwi99alp";
-  };
-
-  buildFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-  installPhase = ''
-    # Manually copy, make install copies to /usr/local/bin
-    mkdir -pv $out/bin/
-    cp stm32flash $out/bin/
-  '';
-
-  meta = with lib; {
-    description = "Open source flash program for the STM32 ARM processors using the ST bootloader";
-    homepage = "https://sourceforge.net/projects/stm32flash/";
-    license = lib.licenses.gpl2;
-    platforms = platforms.all; # Should work on all platforms
-    maintainers = with maintainers; [ elitak ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 803840ae0eaf..5500a64c1362 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14473,7 +14473,7 @@ with pkgs;
 
   stm32cubemx = callPackage ../development/tools/misc/stm32cubemx { };
 
-  stm32flash = callPackage ../development/tools/misc/stm32flash { };
+  stm32flash = callPackage ../development/embedded/stm32/stm32flash { };
 
   strace = callPackage ../development/tools/misc/strace { };
 
