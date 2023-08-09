From: "klchen0112" <klchen0112@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] plexamp: fix darwin pkgs
Date: Wed, 09 Aug 2023 06:06:12 +0000
Message-ID: <248091.patch.7c45a46aa967@nixpkgs.nixlore.dev>
In-Reply-To: <248091@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091/commits/7c45a46aa967da701a5d0d8fcd32bf4c376db686
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/darwin.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/audio/plexamp/darwin.nix b/pkgs/applications/audio/plexamp/darwin.nix
index b00592ae4075..51131e9d5acd 100644
--- a/pkgs/applications/audio/plexamp/darwin.nix
+++ b/pkgs/applications/audio/plexamp/darwin.nix
@@ -5,31 +5,24 @@
 , pname
 , version
 , meta
-, ...
 }:
 
 stdenv.mkDerivation {
   inherit pname version meta;
   src =
     if stdenv.isAarch64 then
-      (fetchurl
+      fetchurl
         {
           url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-arm64.dmg";
           sha256 = "sha256-VmADu5vC2SZs930mgSw0uF69xSsPfTy/1feBYTHM55g=";
-        })
+        }
     else
-      (
-        fetchurl
-          {
-            url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.dmg";
-            sha256 = "sha256-gXJySo/8LwDkyR0mJNou5BD+7oxx6Crmcatf/uyMTjQ=";
-          }
-      );
+      fetchurl {
+        url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.dmg";
+        sha256 = "sha256-gXJySo/8LwDkyR0mJNou5BD+7oxx6Crmcatf/uyMTjQ=";
+      };
 
-  dontPatch = true;
-  dontConfigure = true;
   dontBuild = true;
-  dontFixup = true;
 
   nativeBuildInputs = [ undmg ];
 
