From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uchmviewer: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:50:47 +0000
Message-ID: <601503.patch.926e4a43a6c1@nixpkgs.nixlore.dev>
In-Reply-To: <601503@nixpkgs.nixlore.dev>
References: <601503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601503/commits/926e4a43a6c120b1b5cc3b3f4b37564016abf88a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uchmviewer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/uc/uchmviewer/package.nix b/pkgs/by-name/uc/uchmviewer/package.nix
index b716a580e937..67500747eaab 100644
--- a/pkgs/by-name/uc/uchmviewer/package.nix
+++ b/pkgs/by-name/uc/uchmviewer/package.nix
@@ -6,6 +6,7 @@
   libzip,
   qt6,
   cmake,
+  gettext,
   nix-update-script,
 }:
 
@@ -20,8 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-y2ya2HjwC/TEdWrJ/o9lMgbWNenXQ2qK0TNkpSgDgls=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
+    gettext
     qt6.wrapQtAppsHook
   ];
 
