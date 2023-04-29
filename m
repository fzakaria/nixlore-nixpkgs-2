From: "takov751" <40316768+takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio-plugins.obs-scale-to-sound: init at 1.2.2
Date: Sat, 29 Apr 2023 04:19:37 +0000
Message-ID: <228841.patch.10e32eb3bf57@nixpkgs.nixlore.dev>
In-Reply-To: <228841@nixpkgs.nixlore.dev>
References: <228841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228841/commits/10e32eb3bf5784379c1b6d109b8f75995c550fbe
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  1 +
 .../obs-studio/plugins/obs-scale-to-sound.nix | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index fdb2b43d9735..61b56209fdda 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -32,6 +32,7 @@
 
   obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix { };
 
+  obs-scale-to-sound = qt6Packages.callPackage ./obs-scale-to-sound.nix { };
   obs-source-clone = callPackage ./obs-source-clone.nix { };
 
   obs-source-record = callPackage ./obs-source-record.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
new file mode 100644
index 000000000000..c5424b439a57
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qtbase
+, xorg
+, libxkbcommon
+, libxkbfile
+, obs-studio
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-scale-to-sound";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "dimtpap";
+    repo = "obs-scale-to-sound";
+    rev = version;
+    sha256 = "04k7f7v756vdsan95g73cc29lrs61jis738v37a3ihi3ivps3ma3";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [
+    obs-studio qtbase xorg.libX11 xorg.libXau xorg.libXdmcp xorg.libXtst xorg.libXext
+    xorg.libXi xorg.libXt xorg.libXinerama libxkbcommon libxkbfile
+  ];
+  dontWrapQtApps = true;
+
+  #postInstall = ''
+  #  mkdir $out/lib $out/share
+  #  mv $out/obs-plugins/64bit $out/lib/obs-plugins
+  #  mv $out/data $out/share/obs
+  #'';
+
+  meta = {
+    description = "A plugin for OBS Studio that adds a filter which makes a source scale based on the audio levels of any audio source you choose";
+    homepage = "https://github.com/dimtpap/obs-scale-to-sound";
+    maintainers = with lib.maintainers; [ takov751 ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+}
