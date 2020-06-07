From: "Avi Caspe" <avi.caspe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] caster-soundboard: init at unstable-2019-9-28
Date: Sun, 07 Jun 2020 03:46:10 +0000
Message-ID: <89714.patch.6ea6adfdd658@nixpkgs.nixlore.dev>
In-Reply-To: <89714@nixpkgs.nixlore.dev>
References: <89714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89714/commits/6ea6adfdd6585ab8b2bd5e31f186a58c9ad8af5e
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/caster-soundboard/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/audio/caster-soundboard/default.nix

diff --git a/pkgs/applications/audio/caster-soundboard/default.nix b/pkgs/applications/audio/caster-soundboard/default.nix
new file mode 100644
index 000000000000..4fd769227221
--- /dev/null
+++ b/pkgs/applications/audio/caster-soundboard/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, mkDerivation
+, qmake, qtmultimedia, gst_all_1 }:
+
+mkDerivation {
+  name = "caster-soundboard";
+  version = "unstable-2019-9-28";
+  src = fetchFromGitHub {
+    owner = "JupiterBroadcasting";
+    repo = "CasterSoundboard";
+    rev = "1a84315b3a3d4bdca1a4b784bd19460637f44438";
+    sha256 = "1npjcxw304hv8ihwv13cslbn2rcd6iqnknyqz94rdi496d1kfwv1";
+  };
+  sourceRoot = "source/CasterSoundboard";
+
+  buildInputs = [
+    qtmultimedia
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+  ];
+  nativeBuildInputs = [ qmake ];
+
+  enableParallelBuilding = true;
+
+  qtWrapperArgs = [
+    ''--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"''
+  ];
+
+  meta = {
+    description = "A soundboard for hot-keying and playing back sounds.";
+    homepage = "https://github.com/JupiterBroadcasting/CasterSoundboard";
+    maintainers = [ stdenv.lib.maintainers.iqubic ];
+    license = stdenv.lib.licenses.lgpl3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2b95da052c2..cdbc61263742 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18908,6 +18908,8 @@ in
 
   carla = qt5.callPackage ../applications/audio/carla { };
 
+  caster-soundboard = libsForQt5.callPackage ../applications/audio/caster-soundboard { };
+
   catimg = callPackage ../tools/misc/catimg { };
 
   catt = python3Packages.callPackage ../applications/video/catt { };
