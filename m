From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] obs-studio-plugins.multi-rtmp: normalized name and folder
Date: Thu, 21 Jul 2022 23:05:21 +0000
Message-ID: <182401.patch.b58640cf0a48@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401/commits/b58640cf0a482dde0421a5d1c111e0e2ca3f011b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  4 ++-
 .../obs-studio/plugins/multi-rtmp/default.nix | 31 +++++++++++++++++++
 .../obs-studio/plugins/obs-multi-rtmp.nix     | 31 -------------------
 3 files changed, 34 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/multi-rtmp/default.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index fa2220f61d64..ea3c509b912a 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -12,7 +12,9 @@ rec {
   move-transition = callPackage ./move-transition {};
     obs-move-transition = move-transition; # Alias added 2022-07-21
 
-  obs-multi-rtmp = libsForQt5.callPackage ./obs-multi-rtmp.nix {};
+  multi-rtmp = libsForQt5.callPackage ./multi-rtmp {};
+    obs-multi-rtmp = multi-rtmp; # Alias added 2022-07-21
+
   obs-ndi = libsForQt5.callPackage ./obs-ndi.nix {};
   obs-websocket = libsForQt5.callPackage ./obs-websocket.nix {};
   wlrobs = callPackage ./wlrobs.nix {};
diff --git a/pkgs/applications/video/obs-studio/plugins/multi-rtmp/default.nix b/pkgs/applications/video/obs-studio/plugins/multi-rtmp/default.nix
new file mode 100644
index 000000000000..a6c84cbbbef0
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/multi-rtmp/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, obs-studio, cmake, qtbase }:
+
+stdenv.mkDerivation rec {
+  pname = "obs-multi-rtmp";
+  version = "0.2.8.1";
+
+  src = fetchFromGitHub {
+    owner = "sorayuki";
+    repo = "obs-multi-rtmp";
+    rev = version;
+    sha256 = "sha256-OhatuSlDJ2VDNorM4QfoKPYKyv5YpN8EnIelLdBTlZ0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio qtbase ];
+
+  cmakeFlags = [
+    "-DLIBOBS_INCLUDE_DIR=${obs-studio}/include/obs"
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/sorayuki/obs-multi-rtmp/";
+    changelog = "https://github.com/sorayuki/obs-multi-rtmp/releases/tag/${version}";
+    description = "Multi-site simultaneous broadcast plugin for OBS Studio";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ jk ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp.nix
deleted file mode 100644
index a6c84cbbbef0..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, obs-studio, cmake, qtbase }:
-
-stdenv.mkDerivation rec {
-  pname = "obs-multi-rtmp";
-  version = "0.2.8.1";
-
-  src = fetchFromGitHub {
-    owner = "sorayuki";
-    repo = "obs-multi-rtmp";
-    rev = version;
-    sha256 = "sha256-OhatuSlDJ2VDNorM4QfoKPYKyv5YpN8EnIelLdBTlZ0=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio qtbase ];
-
-  cmakeFlags = [
-    "-DLIBOBS_INCLUDE_DIR=${obs-studio}/include/obs"
-  ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/sorayuki/obs-multi-rtmp/";
-    changelog = "https://github.com/sorayuki/obs-multi-rtmp/releases/tag/${version}";
-    description = "Multi-site simultaneous broadcast plugin for OBS Studio";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ jk ];
-    platforms = [ "x86_64-linux" "i686-linux" ];
-  };
-}
