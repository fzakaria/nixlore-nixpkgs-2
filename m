From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple_sdk: 10.12 -> 10.13
Date: Wed, 28 Oct 2020 15:02:56 +0000
Message-ID: <101940.patch.74900c1bd04f@nixpkgs.nixlore.dev>
In-Reply-To: <101940@nixpkgs.nixlore.dev>
References: <101940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101940/commits/74900c1bd04fac15a93d82df2d86dd700f2e41e8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/default.nix | 12 ++++++------
 pkgs/stdenv/darwin/default.nix                |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
index 89c13d0b92d7..32f41510317e 100644
--- a/pkgs/os-specific/darwin/apple-sdk/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, xar, cpio, pkgs, python3, pbzx, lib }:
 
-let version = "10.12"; in
+let version = "10.13"; in
 
 # Ensure appleSdkVersion is up to date.
 assert stdenv.isDarwin -> stdenv.appleSdkVersion == version;
@@ -11,14 +11,14 @@ let
     pname = "MacOS_SDK";
     inherit version;
 
-    # This URL comes from https://swscan.apple.com/content/catalogs/others/index-10.12.merged-1.sucatalog, which we found by:
-    #  1. Google: site:swscan.apple.com and look for a name that seems appropriate for your version
+    # This URL comes from https://swscan.apple.com/content/catalogs/others/index-10.13-1.sucatalog.gz, which we found by:
+    #  1. DuckDuckGo: site:swscan.apple.com and DevSDK .pkg
     #  2. In the resulting file, search for a file called DevSDK ending in .pkg
-    #  3. ???
+    #  3. Use curl and not your browser or wget to download the file
     #  4. Profit
     src = fetchurl {
-      url    = "http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg";
-      sha256 = "13xq34sb7383b37hwy076gnhf96prpk1b4087p87xnwswxbrisih";
+      url    = "http://swcdn.apple.com/content/downloads/50/15/041-91747-A_WICZE7RNVZ/rayjnqf847xflt3tan8o8agod67eq88cav/DevSDK_macOS1013_Public.pkg";
+      sha256 = "1dl1ypxh9l5xp9h2cyv332apawbxxgc2bbkk6223958f1kdak4d6";
     };
 
     nativeBuildInputs = [ xar cpio python3 pbzx ];
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 58da8b71b650..8d0dd01ee17e 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1,7 +1,7 @@
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
 # The version of darwin.apple_sdk used for sources provided by apple.
-, appleSdkVersion ? "10.12"
+, appleSdkVersion ? "10.13"
 # Minimum required macOS version, used both for compatibility as well as reproducability.
 , macosVersionMin ? "10.12"
 # Allow passing in bootstrap files directly so we can test the stdenv bootstrap process when changing the bootstrap tools
