From: "takov751" <40316768+takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.waveform: init at 1.6.1
Date: Thu, 27 Apr 2023 03:30:46 +0000
Message-ID: <228442.patch.a661e221fdf6@nixpkgs.nixlore.dev>
In-Reply-To: <228442@nixpkgs.nixlore.dev>
References: <228442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228442/commits/a661e221fdf668f3ddce0c0abb32bdfc3e4879b0
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/plugins/waveform.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/waveform.nix b/pkgs/applications/video/obs-studio/plugins/waveform.nix
index ead91a83a432..ace31a9b9045 100644
--- a/pkgs/applications/video/obs-studio/plugins/waveform.nix
+++ b/pkgs/applications/video/obs-studio/plugins/waveform.nix
@@ -26,9 +26,12 @@ stdenv.mkDerivation rec {
     "-DBUILTIN_FFTW=ON"
   ];
 
-
-  #postInstall = ''
-  #'';
+  postInstall = ''
+    mkdir -p  $out/lib $out/share/obs/obs-plugins
+    mv $out/waveform/bin/64bit $out/lib/obs-plugins
+    mv $out/waveform/data $out/share/obs/obs-plugins/waveform
+    rm -rf $out/waveform
+  '';
 
   meta = with lib; {
     description = "Waveform is an audio spectral analysis plugin for OBS";
