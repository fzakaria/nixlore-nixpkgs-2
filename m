From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linyaps: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:02:55 +0000
Message-ID: <601767.patch.07aa8ed3870c@nixpkgs.nixlore.dev>
In-Reply-To: <601767@nixpkgs.nixlore.dev>
References: <601767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601767/commits/07aa8ed3870c87664f3b5da7bbdce104276b0b48
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
index 0896e80e201e..ac862b1ed941 100644
--- a/pkgs/by-name/li/linyaps/package.nix
+++ b/pkgs/by-name/li/linyaps/package.nix
@@ -5,11 +5,13 @@
   cmake,
   copyDesktopItems,
   pkg-config,
+  bashNonInteractive,
   qt6Packages,
   linyaps-box,
   cli11,
   curl,
   elfutils,
+  gettext,
   gpgme,
   gtest,
   libarchive,
@@ -69,7 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'LINGLONG_CLIENT_PATH' 'LINGLONG_CLIENT_NAME'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of installed scripts
     cli11
     curl
     elfutils
@@ -93,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     copyDesktopItems
+    gettext
     pkg-config
     qt6Packages.wrapQtAppsHook
   ];
