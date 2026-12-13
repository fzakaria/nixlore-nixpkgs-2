From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_labplot:_2.12.1_=E2=86=92_3.0.0?=
Date: Sun, 13 Dec 2026 12:51:21 +0000
Message-ID: <601838.patch.08a7bd40024f@nixpkgs.nixlore.dev>
In-Reply-To: <601838@nixpkgs.nixlore.dev>
References: <601838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601838/commits/08a7bd40024f357a8ec8321753c198df13e6f193
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labplot/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/la/labplot/package.nix b/pkgs/by-name/la/labplot/package.nix
index 83fb62803d2c..9f3d92a883c4 100644
--- a/pkgs/by-name/la/labplot/package.nix
+++ b/pkgs/by-name/la/labplot/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   cmake,
   pkg-config,
   kdePackages,
@@ -28,22 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labplot";
-  version = "2.12.1";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/labplot/labplot-${finalAttrs.version}.tar.xz";
-    hash = "sha256-4oFVv930DltvfEeRMTVW0eSBOARPIW8hDVFbn21sEGo=";
+    hash = "sha256-22T4hEYHqz/JOHNcGy9A4gDkVlERUy1LihCI8mwsB+g=";
   };
 
-  patches = [
-    # backport build fix
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/education/labplot/-/commit/c2db2ec28aa8958f7041ae5cd03ddae9f44e5aa3.diff";
-      hash = "sha256-0biKZXWMs5y1U9phAivEAbd2N4C/CiOKvk/QRAaPimo=";
-    })
-  ];
-
   cmakeFlags = [
     "-DQT_FIND_PRIVATE_MODULES=ON"
   ];
