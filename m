From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] libreoffice: add integration test and use `lib.fakeSha256`
Date: Wed, 01 Jun 2022 08:43:40 +0000
Message-ID: <175712.patch.6fa63ae9edbf@nixpkgs.nixlore.dev>
In-Reply-To: <175712@nixpkgs.nixlore.dev>
References: <175712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175712/commits/6fa63ae9edbff637f9de099055674a60acd21b78
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2fb0615a66d2d7bd4745aeec995645e7cb01411b)
---
 pkgs/applications/office/libreoffice/darwin/darwin.nix     | 7 +++----
 .../applications/office/libreoffice/darwin/update-test.nix | 5 ++++-
 .../office/libreoffice/darwin/update-utils.nix             | 5 +----
 3 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/darwin/darwin.nix b/pkgs/applications/office/libreoffice/darwin/darwin.nix
index 1bb1b0fc5580..2228d6bbfe6f 100644
--- a/pkgs/applications/office/libreoffice/darwin/darwin.nix
+++ b/pkgs/applications/office/libreoffice/darwin/darwin.nix
@@ -52,8 +52,7 @@ stdenvNoCC.mkDerivation {
     let
       inherit (import ./update-utils.nix { inherit lib; })
         getLatestStableVersion
-        getSha256
-        nullHash;
+        getSha256;
       newVersion = getLatestStableVersion;
       newAarch64Sha256 = getSha256 dist."aarch64-darwin".url version newVersion;
       newX86_64Sha256 = getSha256 dist."x86_64-darwin".url version newVersion;
@@ -65,9 +64,9 @@ stdenvNoCC.mkDerivation {
         set -eou pipefail
 
         # reset version first so that both platforms are always updated and in sync
-        update-source-version libreoffice 0 ${nullHash} --system=aarch64-darwin
+        update-source-version libreoffice 0 ${lib.fakeSha256} --system=aarch64-darwin
         update-source-version libreoffice ${newVersion} ${newAarch64Sha256} --system=aarch64-darwin
-        update-source-version libreoffice 0 ${nullHash} --system=x86_64-darwin
+        update-source-version libreoffice 0 ${lib.fakeSha256} --system=x86_64-darwin
         update-source-version libreoffice ${newVersion} ${newX86_64Sha256} --system=x86_64-darwin
       '';
 
diff --git a/pkgs/applications/office/libreoffice/darwin/update-test.nix b/pkgs/applications/office/libreoffice/darwin/update-test.nix
index d77992263f3f..994a923c556d 100644
--- a/pkgs/applications/office/libreoffice/darwin/update-test.nix
+++ b/pkgs/applications/office/libreoffice/darwin/update-test.nix
@@ -4,7 +4,8 @@
 let
   inherit (import ./update-utils.nix { inherit (pkgs) lib; })
     extractLatestVersionFromHtml
-    extractSha256FromHtml;
+    extractSha256FromHtml
+    getLatestStableVersion;
 in
 nixt.mkSuite "LibreOffice Updater"
 {
@@ -38,6 +39,8 @@ nixt.mkSuite "LibreOffice Updater"
     in
     "7.3.3" == actual;
 
+  "should extract latest stable version from website" = (builtins.compareVersions getLatestStableVersion "7.3.3") >= 0;
+
   "should extract sha256 from html" =
     let
       sha256Html = "50ed3deb8d9c987516e2687ebb865bca15486c69da79f1b6d74381e43f2ec863  LibreOffice_7.3.3_MacOS_aarch64.dmg\n";
diff --git a/pkgs/applications/office/libreoffice/darwin/update-utils.nix b/pkgs/applications/office/libreoffice/darwin/update-utils.nix
index 71d8417e6747..766e858e33e2 100644
--- a/pkgs/applications/office/libreoffice/darwin/update-utils.nix
+++ b/pkgs/applications/office/libreoffice/darwin/update-utils.nix
@@ -39,8 +39,6 @@ let
   getSha256Url = dmgUrl: oldVersion: newVersion:
     (builtins.replaceStrings [ oldVersion ] [ newVersion ] dmgUrl) + ".sha256";
 
-  # nullHash :: String
-  nullHash = "0000000000000000000000000000000000000000000000000000000000000000";
 in
 {
   inherit
@@ -49,6 +47,5 @@ in
     getLatestStableVersion
     extractSha256FromHtml
     getSha256
-    getSha256Url
-    nullHash;
+    getSha256Url;
 }
