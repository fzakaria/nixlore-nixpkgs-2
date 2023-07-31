From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {bambootracker,bambootracker-qt6}: Adapt to upcoming RtAudio 6.0.0
Date: Mon, 31 Jul 2023 15:03:33 +0000
Message-ID: <246368.patch.547ed4c0cb27@nixpkgs.nixlore.dev>
In-Reply-To: <246368@nixpkgs.nixlore.dev>
References: <246368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246368/commits/547ed4c0cb2756db10dfeefbc375c034504d19c4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bambootracker/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
index 0cb33062bd0e..f35e4eba680e 100644
--- a/pkgs/applications/audio/bambootracker/default.nix
+++ b/pkgs/applications/audio/bambootracker/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch
 , pkg-config
 , qmake
 , qt5compat ? null
@@ -25,6 +26,18 @@ stdenv.mkDerivation rec {
     hash = "sha256-Ymi1tjJCgStF0Rtseelq/YuTtBs2PrbF898TlbjyYUw=";
   };
 
+  patches = lib.optionals (lib.versionAtLeast rtaudio.version "6") [
+    # RtAudio 6.0.0 is a breaking API change, this commit makes a hard switch to the new API
+    # Remove when BambooTracker > 0.6.1, RtAudio >= 6.0.0
+    # Maybe revert the patch if BambooTracker is bumped before RtAudio bump is merged?
+    (fetchpatch {
+      name = "0001-bambootracker-RtAudio-6.0.0-support.patch";
+      url = "https://github.com/BambooTracker/BambooTracker/commit/cac47862a4d77d62d5d6fc488946b2e312c8f5af.patch";
+      includes = [ "BambooTracker/audio/audio_stream_rtaudio.cpp" ];
+      hash = "sha256-JK6MoPit9UXlSepKO5PldzQPgGvnqS171YiCwAKyUJc=";
+    })
+  ];
+
   postPatch = lib.optionalString (lib.versionAtLeast qtbase.version "6.0") ''
     # Work around lrelease finding in qmake being broken by using pre-Qt5.12 code path
     # https://github.com/NixOS/nixpkgs/issues/214765
