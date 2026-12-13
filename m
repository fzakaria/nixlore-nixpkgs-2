From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencpn: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:12:02 +0000
Message-ID: <601773.patch.0176462ce758@nixpkgs.nixlore.dev>
In-Reply-To: <601773@nixpkgs.nixlore.dev>
References: <601773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601773/commits/0176462ce758b140b1030fa21e5c1e5e102c8535
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencpn/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencpn/package.nix b/pkgs/by-name/op/opencpn/package.nix
index e00c17296a19..ddd6aea7aa57 100644
--- a/pkgs/by-name/op/opencpn/package.nix
+++ b/pkgs/by-name/op/opencpn/package.nix
@@ -66,10 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '/fixup_bundle/d; /NO_DEFAULT_PATH/d' CMakeLists.txt
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    gtest
+    gitMinimal # Applies the libdnet patch
     wrapGAppsHook3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -85,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     dbus
     flac
-    gitMinimal
+    gtest # Tests are always configured
     shapelib
   ]
   ++ [
@@ -130,10 +133,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DOCPN_BUNDLE_DOCS=true"
+    (lib.cmakeFeature "wxWidgets_CONFIG_EXECUTABLE" "${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}")
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Override OpenCPN platform detection.
     "-DOCPN_TARGET_TUPLE=unknown;unknown;${stdenv.hostPlatform.linuxArch}"
+    (lib.cmakeFeature "APLAY" "${lib.getExe' alsa-utils "aplay"}")
   ];
 
   env.NIX_CFLAGS_COMPILE = toString (
