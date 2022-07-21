From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] obs-studio-plugins.wlrobs: normalize folder
Date: Thu, 21 Jul 2022 23:05:27 +0000
Message-ID: <182401.patch.3e4970a75261@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401/commits/3e4970a75261b661f9d02ab7965ac8c2b918ee73
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +-
 .../video/obs-studio/plugins/wlrobs.nix       | 26 -------------------
 .../obs-studio/plugins/wlrobs/default.nix     | 26 +++++++++++++++++++
 3 files changed, 27 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/wlrobs.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/wlrobs/default.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 035ab79f58a0..31606d0def7c 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -30,5 +30,5 @@ rec {
   websocket = libsForQt5.callPackage ./websocket {};
     obs-websocket = websocket; # Alias added 2022-07-21
 
-  wlrobs = callPackage ./wlrobs.nix {};
+  wlrobs = callPackage ./wlrobs {};
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
deleted file mode 100644
index adae03036f81..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchhg
-, meson, pkg-config, ninja
-, wayland, obs-studio, libX11
-}:
-
-stdenv.mkDerivation {
-  pname = "wlrobs";
-  version = "unstable-2021-05-13";
-
-  src = fetchhg {
-    url = "https://hg.sr.ht/~scoopta/wlrobs";
-    rev = "4184a4a8ea7dc054c993efa16007f3a75b2c6f51";
-    sha256 = "146xirzd3nw1sd216y406v1riky9k08b6a0j4kwxrif5zyqa3adc";
-  };
-
-  nativeBuildInputs = [ meson pkg-config ninja ];
-  buildInputs = [ wayland obs-studio libX11 ];
-
-  meta = with lib; {
-    description = "An obs-studio plugin that allows you to screen capture on wlroots based wayland compositors";
-    homepage = "https://hg.sr.ht/~scoopta/wlrobs";
-    maintainers = with maintainers; [ grahamc V ];
-    license = licenses.gpl3Plus;
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs/default.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs/default.nix
new file mode 100644
index 000000000000..adae03036f81
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/wlrobs/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchhg
+, meson, pkg-config, ninja
+, wayland, obs-studio, libX11
+}:
+
+stdenv.mkDerivation {
+  pname = "wlrobs";
+  version = "unstable-2021-05-13";
+
+  src = fetchhg {
+    url = "https://hg.sr.ht/~scoopta/wlrobs";
+    rev = "4184a4a8ea7dc054c993efa16007f3a75b2c6f51";
+    sha256 = "146xirzd3nw1sd216y406v1riky9k08b6a0j4kwxrif5zyqa3adc";
+  };
+
+  nativeBuildInputs = [ meson pkg-config ninja ];
+  buildInputs = [ wayland obs-studio libX11 ];
+
+  meta = with lib; {
+    description = "An obs-studio plugin that allows you to screen capture on wlroots based wayland compositors";
+    homepage = "https://hg.sr.ht/~scoopta/wlrobs";
+    maintainers = with maintainers; [ grahamc V ];
+    license = licenses.gpl3Plus;
+    platforms = [ "x86_64-linux" ];
+  };
+}
