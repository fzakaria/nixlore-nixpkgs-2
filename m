From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: declare private dependencies for static linking
Date: Sun, 03 Jul 2022 20:16:13 +0000
Message-ID: <180045.patch.5eb91b5fd583@nixpkgs.nixlore.dev>
In-Reply-To: <180045@nixpkgs.nixlore.dev>
References: <180045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180045/commits/5eb91b5fd583319615db573180707157abe46379
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Identified by Kiskae in https://github.com/grahamc/libcryptsetup-static-rust/pull/1/files#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0R30-R37
---
 pkgs/os-specific/linux/cryptsetup/default.nix |  2 +-
 .../linux/cryptsetup/mr366-static-link.patch  | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/cryptsetup/mr366-static-link.patch

diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
index be819802394e..6e4148a354bb 100644
--- a/pkgs/os-specific/linux/cryptsetup/default.nix
+++ b/pkgs/os-specific/linux/cryptsetup/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   # Disable 4 test cases that fail in a sandbox
-  patches = [ ./disable-failing-tests.patch ];
+  patches = [ ./disable-failing-tests.patch ./mr366-static-link.patch ];
 
   postPatch = ''
     patchShebangs tests
diff --git a/pkgs/os-specific/linux/cryptsetup/mr366-static-link.patch b/pkgs/os-specific/linux/cryptsetup/mr366-static-link.patch
new file mode 100644
index 000000000000..2ef63dc2f329
--- /dev/null
+++ b/pkgs/os-specific/linux/cryptsetup/mr366-static-link.patch
@@ -0,0 +1,22 @@
+From 836017eb3f443c7133d8d585e093f5eb8653e405 Mon Sep 17 00:00:00 2001
+From: Graham Christensen <graham@grahamc.com>
+Date: Sun, 3 Jul 2022 19:43:45 +0000
+Subject: [PATCH] libcryptsetup.pc: declare private dependencies
+
+Otherwise statically linking against it fails.
+---
+ lib/libcryptsetup.pc.in | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/lib/libcryptsetup.pc.in b/lib/libcryptsetup.pc.in
+index f3d3fb14..2d1378b6 100644
+--- a/lib/libcryptsetup.pc.in
++++ b/lib/libcryptsetup.pc.in
+@@ -8,3 +8,4 @@ Description: cryptsetup library
+ Version: @LIBCRYPTSETUP_VERSION@
+ Cflags: -I${includedir}
+ Libs: -L${libdir} -lcryptsetup
++Requires.private: uuid, json-c, devmapper, libcrypto, blkid
+-- 
+GitLab
+
