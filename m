From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: add flask with enableZero
Date: Sat, 20 Jun 2020 19:55:26 +0000
Message-ID: <91187.patch.ddb81f7a4246@nixpkgs.nixlore.dev>
In-Reply-To: <91187@nixpkgs.nixlore.dev>
References: <91187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91187/commits/ddb81f7a4246904066b16b316b63eec1c67f40cf
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 662dba65be42..3f8644c5fbfd 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -26,6 +26,7 @@
 , enableSubsonicupdate ? true
 , enableThumbnails     ? true
 , enableWeb            ? true
+, enableZero           ? true
 
 # External plugins
 , enableAlternatives   ? false
@@ -50,6 +51,7 @@ assert enableReplaygain  -> bs1770gain                    != null;
 assert enableSonosUpdate -> pythonPackages.soco           != null;
 assert enableThumbnails  -> pythonPackages.pyxdg          != null;
 assert enableWeb         -> pythonPackages.flask          != null;
+assert enableZero        -> pythonPackages.flask          != null;
 
 with stdenv.lib;
 
@@ -77,6 +79,7 @@ let
     subsonicupdate = enableSubsonicupdate;
     thumbnails = enableThumbnails;
     web = enableWeb;
+    zero = enableZero;
   };
 
   pluginsWithoutDeps = [
@@ -85,7 +88,7 @@ let
     "hook" "ihate" "importadded" "importfeeds" "info" "inline" "ipfs" "lyrics"
     "mbcollection" "mbsubmit" "mbsync" "metasync" "missing" "permissions" "play"
     "plexupdate" "random" "rewrite" "scrub" "smartplaylist" "spotify" "the"
-    "types" "zero"
+    "types"
   ];
 
   enabledOptionalPlugins = attrNames (filterAttrs (_: id) optionalPlugins);
@@ -154,7 +157,8 @@ in pythonPackages.buildPythonApplication rec {
     ++ optional enableMpd           pythonPackages.mpd2
     ++ optional enableSonosUpdate   pythonPackages.soco
     ++ optional enableThumbnails    pythonPackages.pyxdg
-    ++ optional enableWeb           pythonPackages.flask
+    ++ optional (enableWeb
+              || enableZero)        pythonPackages.flask
     ++ optional enableAlternatives  plugins.alternatives
     ++ optional enableCopyArtifacts plugins.copyartifacts;
 
