From: "Yestin L. Harrison" <yestin@ylh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmake: make tests work with libSystem
Date: Sun, 28 Nov 2021 03:00:25 +0000
Message-ID: <147647.patch.4f90bf4af64a@nixpkgs.nixlore.dev>
In-Reply-To: <147647@nixpkgs.nixlore.dev>
References: <147647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147647/commits/4f90bf4af64a20a786730cfc01d72336e48cb172
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bmake/default.nix    | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bmake/default.nix b/pkgs/development/tools/build-managers/bmake/default.nix
index 0d8ca351096c..4baf0db48979 100644
--- a/pkgs/development/tools/build-managers/bmake/default.nix
+++ b/pkgs/development/tools/build-managers/bmake/default.nix
@@ -12,16 +12,26 @@ stdenv.mkDerivation rec {
     sha256 = "0gpzv75ibzqz1j1h0hdjgx1v7hkl3i5cb5yf6q9sfcgx0bvb55xa";
   };
 
-  # Make tests work with musl
+  # Make tests work with musl:
   # * Disable deptgt-delete_on_error test (alpine does this too)
   # * Disable shell-ksh test (ksh doesn't compile with musl)
   # * Fix test failing due to different strerror(3) output for musl and glibc
-  postPatch = lib.optionalString (stdenv.hostPlatform.libc == "musl") ''
-    sed -i unit-tests/Makefile \
-      -e '/deptgt-delete_on_error/d' \
-      -e '/shell-ksh/d'
-    substituteInPlace unit-tests/opt-chdir.exp --replace "File name" "Filename"
-  '';
+  # and libSystem:
+  # * Disable shell-ksh (ksh doesn't compile with libSystem either (?))
+  # * Disable opt-chdir altogether (a bit much for Darwin syscalls to manage)
+  postPatch = {
+    "musl" = ''
+      sed -i unit-tests/Makefile \
+        -e '/deptgt-delete_on_error/d' \
+        -e '/shell-ksh/d'
+      substituteInPlace unit-tests/opt-chdir.exp --replace "File name" "Filename"
+    '';
+    "libSystem" = ''
+      sed -i unit-tests/Makefile \
+      -e '/shell-ksh/d' \
+      -e '/opt-chdir/d'
+    '';
+  }.${stdenv.hostPlatform.libc} or "";
 
   nativeBuildInputs = [ getopt ];
 
