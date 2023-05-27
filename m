From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cantor: add patch which removes julia backend's dependence on julia executable in PATH
Date: Sat, 27 May 2023 18:49:56 +0000
Message-ID: <234479.patch.0671b20e88d7@nixpkgs.nixlore.dev>
In-Reply-To: <234479@nixpkgs.nixlore.dev>
References: <234479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234479/commits/0671b20e88d750b50906671c747eaf06795047f5
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cantor julia backend currently does not allow the executable to be a symlink.
This is an issue if julia is installed using nix (which uses symlinks to install files).

The added patch fixes this issue by not depending on the julia executable to be in PATH
---
 pkgs/applications/kde/cantor.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
index 5d076b19e512..dd6e25982992 100644
--- a/pkgs/applications/kde/cantor.nix
+++ b/pkgs/applications/kde/cantor.nix
@@ -3,6 +3,7 @@
 
 , cmake
 , extra-cmake-modules
+, fetchpatch
 , makeWrapper
 , shared-mime-info
 
@@ -46,6 +47,15 @@
 mkDerivation {
   pname = "cantor";
 
+  patches = [
+    # remove the dependency on Julia's executable
+    (fetchpatch {
+      url = "https://invent.kde.org/education/cantor/-/commit/5c038e422c8fe2fcc14ddca2f8ec8d8c6fbca592.patch";
+      includes = ["src/*"]; # The patch fails on the changelog.md. But we only really need src for building
+      sha256 = "sha256-iYfL8NwDuO0SRotWvx6wipA5l58deuR2g2nJSN20uEQ=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
