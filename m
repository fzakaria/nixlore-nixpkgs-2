From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zbar: make checkPhase work, and enable it
Date: Wed, 19 Apr 2023 02:05:21 +0000
Message-ID: <226968.patch.8ae1865b52bd@nixpkgs.nixlore.dev>
In-Reply-To: <226968@nixpkgs.nixlore.dev>
References: <226968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226968/commits/8ae1865b52bd77162dba6fa32d48cdade697d0fd
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/zbar/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index d5dd766826c6..540baa168fcd 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -24,6 +24,8 @@
 , libintl
 , libiconv
 , Foundation
+, bash
+, python3
 }:
 
 stdenv.mkDerivation rec {
@@ -66,6 +68,18 @@ stdenv.mkDerivation rec {
     qtx11extras
   ];
 
+  nativeCheckInputs = [
+    bash
+    python3
+  ];
+
+  # Note: postConfigure instead of postPatch in order to include some
+  # autoconf-generated files. The template files for the autogen'd scripts are
+  # not chmod +x, so patchShebangs misses them.
+  postConfigure = ''
+    patchShebangs test
+  '';
+
   # Disable assertions which include -dev QtBase file paths.
   env.NIX_CFLAGS_COMPILE = "-DQT_NO_DEBUG";
 
@@ -83,6 +97,8 @@ stdenv.mkDerivation rec {
     "--without-qt"
   ]);
 
+  doCheck = !stdenv.isDarwin;
+
   dontWrapQtApps = true;
   dontWrapGApps = true;
 
