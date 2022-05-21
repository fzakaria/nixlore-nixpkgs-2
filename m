From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gst-deepspeech: init at unstable-2021-04-08
Date: Sat, 21 May 2022 08:13:38 +0000
Message-ID: <173847.patch.abe561672f06@nixpkgs.nixlore.dev>
In-Reply-To: <173847@nixpkgs.nixlore.dev>
References: <173847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173847/commits/abe561672f06732a831dd9f73d97ddf1b960c9ce
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gst-deepspeech/default.nix      | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/libraries/gst-deepspeech/default.nix

diff --git a/pkgs/development/libraries/gst-deepspeech/default.nix b/pkgs/development/libraries/gst-deepspeech/default.nix
new file mode 100644
index 000000000000..d15a529f93dd
--- /dev/null
+++ b/pkgs/development/libraries/gst-deepspeech/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchurl
+, autoreconfHook
+, pkg-config
+, gst_all_1
+, stt
+, stt-models
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gst-deepspeech";
+  version = "unstable-2021-04-08";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "Elleo";
+    repo = "gst-deepspeech";
+    rev = "2aef372a7a1064c90ffb70c12721657bf92fca66";
+    sha256 = "9XGSUYV6jRMsMSA8TO7y7u9T7NihB4azzKJfZ/OPcLI=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    stt
+  ];
+
+  postPatch = ''
+    # https://github.com/Elleo/gst-deepspeech/pull/20
+    substituteInPlace src/gstdeepspeech.cc \
+      --replace "/usr/share/deepspeech/models/deepspeech-0.9.3-models.pbmm" "${stt-models.english.tflite}" \
+      --replace "/usr/share/deepspeech/models/deepspeech-0.9.3-models.scorer" "${stt-models.english.scorer}" \
+      --replace "#include <deepspeech.h>" "" \
+      --replace "DS_" "STT_"
+    substituteInPlace src/gstdeepspeech.h \
+      --replace '#include "deepspeech.h"' "#include <coqui-stt.h>"
+    substituteInPlace src/Makefile.am \
+      --replace "-ldeepspeech" "-lstt"
+  '';
+
+  passthru = {
+    updateScript = unstableGitUpdater {
+      url = "${src.meta.homepage}.git";
+    };
+  };
+
+  meta = {
+    description = "GStreamer plug-in for STT";
+    homepage = "https://github.com/Elleo/gst-deepspeech";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = stt.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d8e08fc7e7..23b9a4d40187 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17564,6 +17564,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AudioToolbox AVFoundation Cocoa CoreFoundation CoreMedia CoreServices CoreVideo DiskArbitration Foundation IOKit MediaToolbox OpenGL VideoToolbox;
   });
 
+  gst-deepspeech = callPackage ../development/libraries/gst-deepspeech { };
+
   gusb = callPackage ../development/libraries/gusb { };
 
   qt-mobility = callPackage ../development/libraries/qt-mobility {};
