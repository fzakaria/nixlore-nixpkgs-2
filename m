From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bootstrap-tools: set page-size on aarch64 to support 64k pages systems
Date: Tue, 14 Dec 2021 10:35:45 +0000
Message-ID: <150659.patch.f846337ff4e9@nixpkgs.nixlore.dev>
In-Reply-To: <150659@nixpkgs.nixlore.dev>
References: <150659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150659/commits/f846337ff4e9e0877ce2e916e9192e639f5dfbd4
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bootstrap-tools/scripts/unpack-bootstrap-tools.sh    | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
index f394869ea915..35b3b79086e3 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
+++ b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
@@ -5,6 +5,7 @@ $builder mkdir $out
 
 # Set the ELF interpreter / RPATH in the bootstrap binaries.
 echo Patching the bootstrap tools...
+patchelf_options=""
 
 if test -f $out/lib/ld.so.?; then
    # MIPS case
@@ -12,6 +13,10 @@ if test -f $out/lib/ld.so.?; then
 elif test -f $out/lib/ld64.so.?; then
    # ppc64(le)
    LD_BINARY=$out/lib/ld64.so.?
+elif test -f $out/lib/ld-linux-aarch64.so.?; then
+   # aarch64
+   LD_BINARY=$out/lib/ld-*so.?
+   patchelf_options="$patchelf_options --page-size 65536"
 else
    # i686, x86_64 and armv5tel
    LD_BINARY=$out/lib/ld-*so.?
@@ -26,13 +31,13 @@ for i in $out/bin/* $out/libexec/gcc/*/*/*; do
     if [ -z "${i##*/liblto*}" ]; then continue; fi
     echo patching "$i"
     LD_LIBRARY_PATH=$out/lib $LD_BINARY \
-        ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
+        ./patchelf $patchelf_options --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
 done
 
 for i in $out/lib/librt-*.so $out/lib/libpcre*; do
     if [ -L "$i" ]; then continue; fi
     echo patching "$i"
-    $out/bin/patchelf --set-rpath $out/lib --force-rpath "$i"
+    $out/bin/patchelf $patchelf_options --set-rpath $out/lib --force-rpath "$i"
 done
 
 export PATH=$out/bin
