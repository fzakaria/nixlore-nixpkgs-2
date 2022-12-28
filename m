From: "Cameron Leslie" <cameronleslie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monitorcontrol: init at 4.1.0
Date: Wed, 28 Dec 2022 01:48:03 +0000
Message-ID: <208042.patch.a8cfa9b5a306@nixpkgs.nixlore.dev>
In-Reply-To: <208042@nixpkgs.nixlore.dev>
References: <208042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208042/commits/a8cfa9b5a306f7ad0d1df1bed9a649530f6c78e8
X-GitHub-Login: cbleslie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/monitorcontrol/default.nix           | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/misc/monitorcontrol/default.nix

diff --git a/pkgs/applications/misc/monitorcontrol/default.nix b/pkgs/applications/misc/monitorcontrol/default.nix
new file mode 100644
index 000000000000..f9002b10b063
--- /dev/null
+++ b/pkgs/applications/misc/monitorcontrol/default.nix
@@ -0,0 +1,33 @@
+{ lib, fetchurl, stdenv, undmg }:
+
+# This cannot be built from source due to the problematic nature of XCode - so
+# this is what it's like when doves cry?
+
+stdenv.mkDerivation rec {
+  pname = "MonitorControl";
+  version = "4.1.0";
+
+  src = fetchurl {
+    url =
+      "https://github.com/MonitorControl/${pname}/releases/download/v${version}/MonitorControl.${version}.dmg";
+    sha256 = "iaxM9j78Sq1EH5TCY240N+D5bG6quk2dZj8T7nt9ATo=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "MonitorControl.app";
+
+  installPhase = ''
+    mkdir -p "$out/Applications/MonitorControl.app"
+    cp -R . "$out/Applications/MonitorControl.app"
+  '';
+
+  meta = with lib; {
+    description = "A macOS system extension to control brightness and volume of external displays with native OSD";
+    longDescription = "Controls your external display brightness and volume and shows native OSD. Use menulet sliders or the keyboard, including native Apple keys!";
+    homepage = "https://github.com/MonitorControl/MonitorControl#readme";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cbleslie ];
+    platforms = platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b81d61fd6f6b..48565fb52755 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30731,6 +30731,8 @@ with pkgs;
 
   mod-distortion = callPackage ../applications/audio/mod-distortion { };
 
+  monitorcontrol = callPackage ../applications/misc/monitorcontrol { };
+
   xmr-stak = callPackage ../applications/misc/xmr-stak { };
 
   xmrig = callPackage ../applications/misc/xmrig { };
