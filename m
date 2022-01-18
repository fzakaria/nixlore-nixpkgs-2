From: "be7a" <git@be7a.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mopidy-ytmusic: reformat patch
Date: Tue, 18 Jan 2022 18:51:47 +0000
Message-ID: <155508.patch.c31a61390bb9@nixpkgs.nixlore.dev>
In-Reply-To: <155508@nixpkgs.nixlore.dev>
References: <155508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155508/commits/c31a61390bb95cfd94a9f85931dba66581301199
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/ytmusic.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
index 27eab0bd9a0b..9f393a0e7520 100644
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ b/pkgs/applications/audio/mopidy/ytmusic.nix
@@ -10,6 +10,11 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0pncyxfqxvznb9y4ksndbny1yf5mxh4089ak0yz86dp2qi5j99iv";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace 'ytmusicapi>=0.20.0,<0.21.0' 'ytmusicapi>=0.20.0'
+  '';
+
   propagatedBuildInputs = [
     mopidy
     python3Packages.ytmusicapi
@@ -21,11 +26,6 @@ python3Packages.buildPythonApplication rec {
   # has no tests
   doCheck = false;
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace 'ytmusicapi>=0.20.0,<0.21.0' 'ytmusicapi>=0.20.0'
-  '';
-
   meta = with lib; {
     description = "Mopidy extension for playing music from YouTube Music";
     homepage = "https://github.com/OzymandiasTheGreat/mopidy-ytmusic";
