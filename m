From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uiua: add darwin support
Date: Wed, 27 Sep 2023 16:42:09 +0000
Message-ID: <257673.patch.acc74f930f0c@nixpkgs.nixlore.dev>
In-Reply-To: <257673@nixpkgs.nixlore.dev>
References: <257673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257673/commits/acc74f930f0c0ff0033f004adfd8c6692a8dd55e
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 12343db35960..9f405a88f7ea 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   audioSupport ? true,
+  darwin,
   alsa-lib,
   pkg-config
 }:
@@ -19,8 +21,20 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-L8TCMe6eHS3QRy6HuTc1WvMfzsDhKx9YYupAkNeBwpk=";
 
-  nativeBuildInputs = lib.optional audioSupport pkg-config;
-  buildInputs = lib.optionals audioSupport [ alsa-lib ];
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [
+    rustPlatform.bindgenHook
+  ] ++ lib.optionals audioSupport [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+  ] ++ lib.optionals (audioSupport && stdenv.isDarwin) [
+    darwin.apple_sdk.frameworks.AudioUnit
+  ] ++ lib.optionals (audioSupport && stdenv.isLinux) [
+    alsa-lib
+  ];
+
   buildFeatures = lib.optional audioSupport "audio";
 
   doCheck = true;
@@ -35,9 +49,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://www.uiua.org/";
     license = licenses.mit;
     mainProgram = "uiua";
-    maintainers = with maintainers; [cafkafk];
-    # TODO: add MacOS support, it should be possible, but I don't own a Mac to
-    # hack on
-    platforms = platforms.linux;
+    maintainers = with maintainers; [ cafkafk ];
   };
 }
