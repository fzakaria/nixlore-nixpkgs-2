From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sunpaper: move to pkgs/by-name
Date: Thu, 21 Sep 2023 04:56:21 +0000
Message-ID: <256437.patch.9b1f0cc4e9f4@nixpkgs.nixlore.dev>
In-Reply-To: <256437@nixpkgs.nixlore.dev>
References: <256437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256437/commits/9b1f0cc4e9f48c2abe42c6606babdbab5359478c
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunpaper/package.nix | 55 ++++++++++++++++++++++++++++
 pkgs/tools/X11/sunpaper/default.nix  | 55 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/su/sunpaper/package.nix
 delete mode 100644 pkgs/tools/X11/sunpaper/default.nix

diff --git a/pkgs/by-name/su/sunpaper/package.nix b/pkgs/by-name/su/sunpaper/package.nix
new file mode 100644
index 000000000000..54d8d3d871ac
--- /dev/null
+++ b/pkgs/by-name/su/sunpaper/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, sunwait
+, wallutils
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sunpaper";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "hexive";
+    repo = "sunpaper";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8s7SS79wCS0nRR7IpkshP5QWJqqKEeBu6EtFPDM+2cM=";
+  };
+
+  buildInputs = [
+    sunwait
+    wallutils
+  ];
+
+  postPatch = ''
+    substituteInPlace sunpaper.sh \
+      --replace "sunwait" "${lib.getExe sunwait}" \
+      --replace "setwallpaper" "${lib.getExe' wallutils "setwallpaper"}" \
+      --replace '$HOME/sunpaper/images/' "$out/share/sunpaper/images/"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 sunpaper.sh $out/bin/sunpaper
+    mkdir -p "$out/share/sunpaper/images"
+    cp -R images $out/share/sunpaper/
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/sunpaper --help > /dev/null
+  '';
+
+  meta = {
+    description = "A utility to change wallpaper based on local weather, sunrise and sunset times";
+    homepage = "https://github.com/hexive/sunpaper";
+    license = lib.licenses.asl20;
+    mainProgram = "sunpaper";
+    maintainers = with lib.maintainers; [ eclairevoyant jevy ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/X11/sunpaper/default.nix b/pkgs/tools/X11/sunpaper/default.nix
deleted file mode 100644
index 54d8d3d871ac..000000000000
--- a/pkgs/tools/X11/sunpaper/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, sunwait
-, wallutils
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "sunpaper";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    owner = "hexive";
-    repo = "sunpaper";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-8s7SS79wCS0nRR7IpkshP5QWJqqKEeBu6EtFPDM+2cM=";
-  };
-
-  buildInputs = [
-    sunwait
-    wallutils
-  ];
-
-  postPatch = ''
-    substituteInPlace sunpaper.sh \
-      --replace "sunwait" "${lib.getExe sunwait}" \
-      --replace "setwallpaper" "${lib.getExe' wallutils "setwallpaper"}" \
-      --replace '$HOME/sunpaper/images/' "$out/share/sunpaper/images/"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 sunpaper.sh $out/bin/sunpaper
-    mkdir -p "$out/share/sunpaper/images"
-    cp -R images $out/share/sunpaper/
-
-    runHook postInstall
-  '';
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    $out/bin/sunpaper --help > /dev/null
-  '';
-
-  meta = {
-    description = "A utility to change wallpaper based on local weather, sunrise and sunset times";
-    homepage = "https://github.com/hexive/sunpaper";
-    license = lib.licenses.asl20;
-    mainProgram = "sunpaper";
-    maintainers = with lib.maintainers; [ eclairevoyant jevy ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3dabd1bcd623..5ba1b02d007d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13409,8 +13409,6 @@ with pkgs;
 
   sunwait = callPackage ../applications/misc/sunwait { };
 
-  sunpaper = callPackage ../tools/X11/sunpaper { };
-
   surface-control = callPackage ../applications/misc/surface-control { };
 
   syntex = callPackage ../tools/graphics/syntex { };
