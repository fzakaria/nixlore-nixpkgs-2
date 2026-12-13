From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdvdcss: 1.5.0 -> 1.6.0
Date: Sun, 13 Dec 2026 03:26:13 +0000
Message-ID: <601658.patch.731ba7dd594d@nixpkgs.nixlore.dev>
In-Reply-To: <601658@nixpkgs.nixlore.dev>
References: <601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601658/commits/731ba7dd594d14fa8059d9ca6b7bcbd72977a91e
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improve pkg-config checks, fix licensing and adopt the package.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libdvdcss/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index 99ca597cf859..78c1fc6e870f 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -5,35 +5,46 @@
   meson,
   ninja,
   testers,
+  validatePkgConfig,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdcss";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "libdvdcss";
     tag = finalAttrs.version;
-    hash = "sha256-xQWfAfxqsaLZN0HMozsqY5mSIO9KvZ5RAb4bj/f6WWo=";
+    hash = "sha256-DVIdVIchE6NqKBfYkOsQY62TO5bOwL8q2EFRBmHI1Js=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
+    validatePkgConfig
   ];
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
 
   strictDeps = true;
   __structuredAttrs = true;
 
   meta = {
-    homepage = "http://www.videolan.org/developers/libdvdcss.html";
-    changelog = "https://code.videolan.org/videolan/libdvdcss/blob/${finalAttrs.src.tag}/NEWS";
     description = "Library for decrypting DVDs";
-    license = lib.licenses.gpl2;
+    homepage = "https://www.videolan.org/developers/libdvdcss.html";
+    changelog = "https://code.videolan.org/videolan/libdvdcss/-/blob/${finalAttrs.src.tag}/NEWS";
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus
+        lgpl21Plus # dvdcss/version.h
+      ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "libdvdcss" ];
   };
