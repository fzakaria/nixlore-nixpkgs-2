From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apk-tools: fix build on darwin
Date: Tue, 20 Oct 2020 07:04:47 +0000
Message-ID: <101125.patch.7e56c6b39ec7@nixpkgs.nixlore.dev>
In-Reply-To: <101125@nixpkgs.nixlore.dev>
References: <101125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101125/commits/7e56c6b39ec722b3cf0ae77828f2f1b9527eac88
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/apk-tools/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/tools/package-management/apk-tools/default.nix b/pkgs/tools/package-management/apk-tools/default.nix
index 33c08636e44d..b9db6f01a5f6 100644
--- a/pkgs/tools/package-management/apk-tools/default.nix
+++ b/pkgs/tools/package-management/apk-tools/default.nix
@@ -10,9 +10,11 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [ lua openssl zlib ];
 
   makeFlags = [
+    "CC=cc"
     "SBINDIR=$(out)/bin"
     "LIBDIR=$(out)/lib"
     "LUA_LIBDIR=$(out)/lib/lua/${lib.versions.majorMinor lua.version}"
@@ -26,6 +28,17 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  patchPhase = lib.optionals stdenv.isDarwin ''
+    substituteInPlace libfetch/common.c --replace 'MSG_NOSIGNAL' 'MSG_HAVEMORE'
+    substituteInPlace src/archive.c --replace '#include <sys/sysmacros.h>' ""
+    substituteInPlace src/archive.c --replace 'mknodat' "mknod"
+    substituteInPlace src/common.c --replace 'malloc.h' "stdlib.h"
+    substituteInPlace src/blob.c --replace 'malloc.h' "stdlib.h"
+    substituteInPlace src/blob.c --replace 'memrchr' "memchr"
+    substituteInPlace src/apk_defines.h --replace 'endian.h' "stdlib.h"
+    substituteInPlace libfetch/http.c --replace 'strdupa' 'strdup'
+  '';
+
   meta = with lib; {
     homepage = "https://gitlab.alpinelinux.org/alpine/apk-tools";
     description = "Alpine Package Keeper";
