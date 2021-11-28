From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pulseaudio-dlna: minor cleanups
Date: Sun, 28 Nov 2021 13:43:15 +0000
Message-ID: <147712.patch.487c762d0b66@nixpkgs.nixlore.dev>
In-Reply-To: <147712@nixpkgs.nixlore.dev>
References: <147712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147712/commits/487c762d0b664284961acf8ddc56495c55928a7b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1204359faf82a68465ba285f8d40dffd671241e)
---
 .../audio/pulseaudio-dlna/default.nix         | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
index 11c1fd081fd4..98803b32ec9f 100644
--- a/pkgs/applications/audio/pulseaudio-dlna/default.nix
+++ b/pkgs/applications/audio/pulseaudio-dlna/default.nix
@@ -2,26 +2,19 @@
 , lib
 , python3Packages
 , mp3Support ? true
-, lame ? null
+, lame
 , opusSupport ? true
-, opusTools ? null
+, opusTools
 , faacSupport ? false
-, faac ? null
+, faac
 , flacSupport ? true
-, flac ? null
+, flac
 , soxSupport ? true
-, sox ? null
+, sox
 , vorbisSupport ? true
-, vorbis-tools ? null
+, vorbis-tools
 }:
 
-assert mp3Support -> lame != null;
-assert opusSupport -> opusTools != null;
-assert faacSupport -> faac != null;
-assert flacSupport -> flac != null;
-assert soxSupport -> sox != null;
-assert vorbisSupport -> vorbis-tools != null;
-
 python3Packages.buildPythonApplication {
   pname = "pulseaudio-dlna";
   version = "unstable-2021-11-09";
