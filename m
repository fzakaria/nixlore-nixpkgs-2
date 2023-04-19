From: "Dominik Schrempf" <dominik.schrempf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kodiPackages.youtube: use infotagger plugin
Date: Wed, 19 Apr 2023 10:30:00 +0000
Message-ID: <227041.patch.8f75345fa436@nixpkgs.nixlore.dev>
In-Reply-To: <227041@nixpkgs.nixlore.dev>
References: <227041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227041/commits/8f75345fa436486f1cad63c90b5b3d83dbc7fefb
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/226613
---
 pkgs/applications/video/kodi/addons/youtube/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kodi/addons/youtube/default.nix b/pkgs/applications/video/kodi/addons/youtube/default.nix
index 8a9ccc5554f9..bdc4be3a23fa 100644
--- a/pkgs/applications/video/kodi/addons/youtube/default.nix
+++ b/pkgs/applications/video/kodi/addons/youtube/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildKodiAddon, fetchzip, addonUpdateScript, six, requests, inputstreamhelper }:
+{ lib, buildKodiAddon, fetchzip, addonUpdateScript, six, requests, infotagger, inputstreamhelper }:
 
 buildKodiAddon rec {
   pname = "youtube";
@@ -13,6 +13,7 @@ buildKodiAddon rec {
   propagatedBuildInputs = [
     six
     requests
+    infotagger
     inputstreamhelper
   ];
 
