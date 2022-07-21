From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] obs-studio-plugins.pipewire-audio-capture: normalize name and folder
Date: Thu, 21 Jul 2022 23:05:25 +0000
Message-ID: <182401.patch.b3a817b5ae54@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401/commits/b3a817b5ae54c91e23464e1cb0fed928a9a619de
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  4 ++-
 .../plugins/obs-pipewire-audio-capture.nix    | 32 -------------------
 .../pipewire-audio-capture/default.nix        | 32 +++++++++++++++++++
 3 files changed, 35 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/pipewire-audio-capture/default.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 800f7aec74a3..440d58a46007 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -21,10 +21,12 @@ rec {
   nvfbc = callPackage ./nvfbc {};
     obs-nvfbc = nvfbc; # Alias added 2022-07-21
 
+  pipewire-audio-capture = callPackage ./pipewire-audio-capture {};
+    obs-pipewire-audio-capture = pipewire-audio-capture; # Alias added 2022-07-21
+
   websocket = libsForQt5.callPackage ./websocket {};
     obs-websocket = websocket; # Alias added 2022-07-21
 
   wlrobs = callPackage ./wlrobs.nix {};
-  obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix {};
   obs-vkcapture = callPackage ./obs-vkcapture.nix {};
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix b/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
deleted file mode 100644
index 150e7e602536..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, ninja
-, obs-studio
-, pipewire
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-pipewire-audio-capture";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "dimtpap";
-    repo = pname;
-    rev = "${version}";
-    sha256 = "OX27NTUsceEC8kHqlM+oeGjPxguake6lwaXFYsoEqKU=";
-  };
-
-  nativeBuildInputs = [ cmake ninja pkg-config ];
-  buildInputs = [ obs-studio pipewire ];
-
-  meta = with lib; {
-    description = " Audio device and application capture for OBS Studio using PipeWire ";
-    homepage = "https://github.com/dimtpap/obs-pipewire-audio-capture";
-    maintainers = with maintainers; [ Elinvention ];
-    license = licenses.gpl2;
-    platforms = [ "x86_64-linux" "i686-linux" ];
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/pipewire-audio-capture/default.nix b/pkgs/applications/video/obs-studio/plugins/pipewire-audio-capture/default.nix
new file mode 100644
index 000000000000..150e7e602536
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/pipewire-audio-capture/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, obs-studio
+, pipewire
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-pipewire-audio-capture";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "dimtpap";
+    repo = pname;
+    rev = "${version}";
+    sha256 = "OX27NTUsceEC8kHqlM+oeGjPxguake6lwaXFYsoEqKU=";
+  };
+
+  nativeBuildInputs = [ cmake ninja pkg-config ];
+  buildInputs = [ obs-studio pipewire ];
+
+  meta = with lib; {
+    description = " Audio device and application capture for OBS Studio using PipeWire ";
+    homepage = "https://github.com/dimtpap/obs-pipewire-audio-capture";
+    maintainers = with maintainers; [ Elinvention ];
+    license = licenses.gpl2;
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
