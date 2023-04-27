From: "takov751" <40316768+takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio-plugins.waveform: init at 1.6.1
Date: Thu, 27 Apr 2023 03:30:45 +0000
Message-ID: <228442.patch.8d2acc7822f6@nixpkgs.nixlore.dev>
In-Reply-To: <228442@nixpkgs.nixlore.dev>
References: <228442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228442/commits/8d2acc7822f651a607dcc4034e704bf4e7bcba95
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 ++++
 .../video/obs-studio/plugins/default.nix      |  2 +
 .../video/obs-studio/plugins/waveform.nix     | 40 +++++++++++++++++++
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/waveform.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d24939f27b37..907f62f48eaa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15126,6 +15126,13 @@
     githubId = 64192;
     name = "Asumu Takikawa";
   };
+  takov751 = {
+    email = "takov751@protonmail.com";
+    matrix = "@takov751:matrix.org";
+    github = "takov751";
+    githubId = 40316768;
+    name = "Tamas Kovacs";
+  };
   taktoa = {
     email = "taktoa@gmail.com";
     matrix = "@taktoa:matrix.org";
diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 90206246b38e..565e54e73a9d 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -44,5 +44,7 @@
 
   obs-websocket = throw "obs-websocket has been removed: Functionality has been integrated into obs-studio itself.";
 
+  waveform = callPackage ./waveform.nix { };
+
   wlrobs = callPackage ./wlrobs.nix { };
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/waveform.nix b/pkgs/applications/video/obs-studio/plugins/waveform.nix
new file mode 100644
index 000000000000..ead91a83a432
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/waveform.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, fftw
+, pkg-config
+, obs-studio
+}:
+
+stdenv.mkDerivation rec {
+  pname = "waveform";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    fetchSubmodules = true;
+    owner = "phandasm";
+    repo = "waveform";
+    rev = "v${version}";
+    sha256 = "sha256-JIgonKitQwc8+1hxyBuHvDNWUZNimv2ChPCVubnbLQc=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ obs-studio fftw ];
+  cmakeFlags = [
+    #"-DLIBOBS_INCLUDE_DIR=${obs-studio.src}/libobs"
+    "-DBUILTIN_FFTW=ON"
+  ];
+
+
+  #postInstall = ''
+  #'';
+
+  meta = with lib; {
+    description = "Waveform is an audio spectral analysis plugin for OBS";
+    homepage = "https://github.com/phandasm/waveform";
+    maintainers = with maintainers; [ takov751 ];
+    license = licenses.gpl3Plus;
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
