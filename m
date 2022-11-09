From: "Solene Rapenne" <solene.rapenne@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: fix wrapGApp wrapping
Date: Wed, 09 Nov 2022 08:39:15 +0000
Message-ID: <200351.patch.87704111972d@nixpkgs.nixlore.dev>
In-Reply-To: <200351@nixpkgs.nixlore.dev>
References: <200351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200351/commits/87704111972de2b6c311e5a1273ee10dcdbf3c7d
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/audacity/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
index 5e583bf64727..6842fdf3fb94 100644
--- a/pkgs/applications/audio/audacity/default.nix
+++ b/pkgs/applications/audio/audacity/default.nix
@@ -58,6 +58,7 @@
 , CoreAudio
 , CoreAudioKit
 , CoreServices
+, wrapGAppsHook
 }:
 
 # TODO
@@ -93,6 +94,7 @@ stdenv.mkDerivation rec {
     makeWrapper
   ] ++ optionals stdenv.isLinux [
     linuxHeaders
+    wrapGAppsHook
   ];
 
   buildInputs = [
