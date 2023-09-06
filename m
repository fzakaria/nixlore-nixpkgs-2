From: "Alexander Krimm" <alex@wirew0rm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: add soapysdr plugin dependencies
Date: Wed, 06 Sep 2023 20:58:18 +0000
Message-ID: <253708.patch.1899c7ffb9b3@nixpkgs.nixlore.dev>
In-Reply-To: <253708@nixpkgs.nixlore.dev>
References: <253708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253708/commits/1899c7ffb9b352b3d7378926b734fad305dc448a
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for the soapy plugin based blocks to actually work.

Also add gr-core modules to grc module path.
---
 pkgs/applications/radio/gnuradio/3.9.nix     | 4 ++--
 pkgs/applications/radio/gnuradio/default.nix | 4 ++--
 pkgs/applications/radio/gnuradio/wrapper.nix | 4 +---
 3 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.9.nix b/pkgs/applications/radio/gnuradio/3.9.nix
index a393cd5528d5..e46912a17b06 100644
--- a/pkgs/applications/radio/gnuradio/3.9.nix
+++ b/pkgs/applications/radio/gnuradio/3.9.nix
@@ -21,7 +21,7 @@
 , uhd
 , SDL
 , gsl
-, soapysdr
+, soapysdr-with-plugins
 , libsodium
 , libsndfile
 , libunwind
@@ -238,7 +238,7 @@ let
     gr-soapy = {
       cmakeEnableFlag = "GR_SOAPY";
       runtime = [
-        soapysdr
+        soapysdr-with-plugins
       ];
     };
   };
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 49d3c4234cd4..5bfb285d4362 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -23,7 +23,7 @@
 , uhd
 , SDL
 , gsl
-, soapysdr
+, soapysdr-with-plugins
 , libsodium
 , libsndfile
 , libunwind
@@ -258,7 +258,7 @@ let
     gr-soapy = {
       cmakeEnableFlag = "GR_SOAPY";
       runtime = [
-        soapysdr
+        soapysdr-with-plugins
       ];
     };
   };
diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index c38c89fc459b..cc408936d505 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -84,9 +84,7 @@ let
         at-spi2-core
       ]}"
     ]
-    ++ lib.optionals (extraPackages != []) [
-      "--prefix" "GRC_BLOCKS_PATH" ":" "${lib.makeSearchPath "share/gnuradio/grc/blocks" extraPackages}"
-    ]
+    ++ [ "--prefix" "GRC_BLOCKS_PATH" ":" "${lib.makeSearchPath "share/gnuradio/grc/blocks" (extraPackages ++ [ unwrapped ])}" ]
     ++ lib.optionals (unwrapped.hasFeature "gr-qtgui")
       # 3.7 builds with qt4
       (if lib.versionAtLeast unwrapped.versionAttr.major "3.8" then
