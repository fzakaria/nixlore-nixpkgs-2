From: "Nick Fraser" <icanlosh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: Remove ARM patch which no longer exists, and causes builds to break.
Date: Sun, 27 Dec 2020 00:32:13 +0000
Message-ID: <107682.patch.e8ad288134c3@nixpkgs.nixlore.dev>
In-Reply-To: <107682@nixpkgs.nixlore.dev>
References: <107682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107682/commits/e8ad288134c3e193735cf0f384dd11adbf2a462b
X-GitHub-Login: nickfraser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x265/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index dbf1a098f1f7..b36bd8825d24 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -29,13 +29,14 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  patches = [
-    # Fix build on ARM (#406)
-    (fetchpatch {
-      url = "https://bitbucket.org/multicoreware/x265/issues/attachments/406/multicoreware/x265/1527562952.26/406/X265-2.8-asm-primitives.patch";
-      sha256 = "1vf8bpl37gbd9dcbassgkq9i0rp24qm3bl6hx9zv325174bn402v";
-    })
-  ];
+  # Patch URL no longer exists, causes all builds to break. Unable to find replacement.
+  #patches = [
+  #  # Fix build on ARM (#406)
+  #  (fetchpatch {
+  #    url = "https://bitbucket.org/multicoreware/x265/issues/attachments/406/multicoreware/x265/1527562952.26/406/X265-2.8-asm-primitives.patch";
+  #    sha256 = "1vf8bpl37gbd9dcbassgkq9i0rp24qm3bl6hx9zv325174bn402v";
+  #  })
+  #];
 
   postPatch = ''
     sed -i 's/unknown/${version}/g' source/cmake/version.cmake
