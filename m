From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] termusic: sort attributes alphabetically, remove `with lib;`
Date: Sun, 06 Aug 2023 01:07:38 +0000
Message-ID: <247425.patch.404ed786527f@nixpkgs.nixlore.dev>
In-Reply-To: <247425@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425/commits/404ed786527f9610f827a4f9f498b790a8ba9d70
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/termusic/default.nix | 21 ++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
index 107bb5c83fa8..4c0220b26f3f 100644
--- a/pkgs/applications/audio/termusic/default.nix
+++ b/pkgs/applications/audio/termusic/default.nix
@@ -1,13 +1,14 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, protobuf
+{
+  alsa-lib
+, darwin
 , dbus
+, fetchFromGitHub
+, lib
 , openssl
 , pkg-config
-, alsa-lib
-, darwin
+, protobuf
+, rustPlatform
+, stdenv
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -37,10 +38,10 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.AudioUnit
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Terminal Music Player TUI written in Rust";
     homepage = "https://github.com/tramhao/termusic";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ devhell ];
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ devhell ];
   };
 }
