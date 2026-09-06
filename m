From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decibels: migrate to typescript 7
Date: Sun, 06 Sep 2026 14:15:07 +0000
Message-ID: <560563.patch.457f5b56322d@nixpkgs.nixlore.dev>
In-Reply-To: <560563@nixpkgs.nixlore.dev>
References: <560563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560563/commits/457f5b56322ddb4ddf97acb880adacf5f8ba110e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decibels/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/decibels/package.nix b/pkgs/by-name/de/decibels/package.nix
index 918925d5a6b2..a621d11df929 100644
--- a/pkgs/by-name/de/decibels/package.nix
+++ b/pkgs/by-name/de/decibels/package.nix
@@ -11,7 +11,7 @@
   meson,
   ninja,
   pkg-config,
-  typescript_5,
+  typescript_7,
   wrapGAppsHook4,
   gnome,
 }:
@@ -24,6 +24,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mme6FN8jUXyEn8/ep2THOiQeWQVSmbEl6YrqsqeAGtU=";
   };
 
+  patches = [
+    (fetchurl {
+      url = "https://github.com/rxrbln/t2sde/raw/77c85e18a3f99567c225ddd3932379d284d43018/package/audio/decibels/hotfix-ts-expect-error.patch";
+      hash = "sha256-9FNQlzFRUoAzeuzBAZzo3goLLag0e+ZXwzoGCZ9F+Wg=";
+    })
+    (fetchurl {
+      url = "https://github.com/rxrbln/t2sde/raw/77c85e18a3f99567c225ddd3932379d284d43018/package/audio/decibels/typescript6.patch";
+      hash = "sha256-NvDEUN2uLm/IsuPo/cwZ1AB+8E4ZmI39+HE+8d9JxAM=";
+    })
+  ];
+
   nativeBuildInputs = [
     appstream
     blueprint-compiler
@@ -31,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    typescript_5
+    typescript_7
     wrapGAppsHook4
   ];
 
@@ -67,6 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.gnome ];
     mainProgram = "org.gnome.Decibels";
-    platforms = lib.platforms.linux;
+    # platforms = lib.platforms.linux;
   };
 })
