From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] matomo: move to /share/matomo
Date: Sat, 12 Feb 2022 11:08:18 +0000
Message-ID: <159509.patch.ac07c86210e6@nixpkgs.nixlore.dev>
In-Reply-To: <159509@nixpkgs.nixlore.dev>
References: <159509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159509/commits/ac07c86210e68d2d3e7e55dfc6d0a78e3e45dbc6
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/share` shouldn't be used as a root directory.
---
 pkgs/servers/web-apps/matomo/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index ec8a73a307e1..53f14aa7858b 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -61,22 +61,22 @@ let
         '';
 
         # TODO: future versions might rename the PIWIK_… variables to MATOMO_…
-        # TODO: Move more unnecessary files from share/, especially using PIWIK_INCLUDE_PATH.
+        # TODO: Move more unnecessary files from share/matomo, especially using PIWIK_INCLUDE_PATH.
         #       See https://forum.matomo.org/t/bootstrap-php/5926/10 and
         #       https://github.com/matomo-org/matomo/issues/11654#issuecomment-297730843
         installPhase = ''
           runHook preInstall
 
-          # copy everything to share/, used as webroot folder, and then remove what's known to be not needed
-          mkdir -p $out/share
-          cp -ra * $out/share/
+          # copy everything to share/matomo, used as webroot folder, and then remove what's known to be not needed
+          mkdir -p $out/share/matomo
+          cp -ra * $out/share/matomo
           # tmp/ is created by matomo in PIWIK_USER_PATH
-          rmdir $out/share/tmp
+          rmdir $out/share/matomo/tmp
           # config/ needs to be accessed by PIWIK_USER_PATH anyway
-          ln -s $out/share/config $out/
+          ln -s $out/share/matomo/config $out/
 
           makeWrapper ${php}/bin/php $out/bin/matomo-console \
-            --add-flags "$out/share/console"
+            --add-flags "$out/share/matomo/console"
 
           runHook postInstall
         '';
@@ -96,7 +96,7 @@ let
         # The filesToFix list may contain files that are exclusive to only one of the versions we build
         # make sure to test for existence to avoid erroring on an incompatible version and failing
         postFixup = ''
-          pushd $out/share > /dev/null
+          pushd $out/share/matomo > /dev/null
           for f in $filesToFix; do
             if [ -f "$f" ]; then
               length="$(wc -c "$f" | cut -d' ' -f1)"
