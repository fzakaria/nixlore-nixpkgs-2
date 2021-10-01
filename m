From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bespokesynth: init at unstable-2021-09-29
Date: Fri, 01 Oct 2021 15:05:51 +0000
Message-ID: <140158.patch.13b9928f014b@nixpkgs.nixlore.dev>
In-Reply-To: <140158@nixpkgs.nixlore.dev>
References: <140158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140158/commits/13b9928f014b827426d48e1101edc3f781f69aef
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bespokesynth/default.nix            | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/audio/bespokesynth/default.nix

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
new file mode 100644
index 000000000000..5c63b8b1dd57
--- /dev/null
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, cairo, libxkbcommon, xcbutilcursor, xcbutilkeysyms, xcbutil, libXrandr, libXinerama, libXcursor, alsa-lib, libjack2 ,lv2, gcc-unwrapped, libusb1, python
+}:
+
+stdenv.mkDerivation rec {
+  pname = "BespokeSynth";
+  version = "unstable-2021-09-29";
+
+  src = fetchFromGitHub {
+    owner = "BespokeSynth";
+    repo = pname;
+    rev = "494514e56dff59bcb0d385264de4af271c092983";
+    sha256 = "0wsc0glrkiyf6lq3ypnajsn3l3g2c5s46cjvqx95i3vj2yxrcbbw";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ cairo libxkbcommon xcbutilcursor xcbutilkeysyms xcbutil libXrandr libXinerama libXcursor alsa-lib libjack2 lv2 libusb1 python];
+
+  meta = with lib; {
+    description = "Software modular synth";
+    homepage = "https://bespokesynth.com";
+    license = licenses.gpl3Plus;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ magnetophon ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2be394d249c..9df17d5e1ae7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23585,6 +23585,8 @@ with pkgs;
 
   berry = callPackage ../applications/window-managers/berry { };
 
+  bespokesynth = callPackage ../applications/audio/bespokesynth { };
+
   bevelbar = callPackage ../applications/window-managers/bevelbar { };
 
   bibletime = libsForQt5.callPackage ../applications/misc/bibletime { };
