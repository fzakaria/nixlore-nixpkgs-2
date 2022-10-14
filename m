From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: Create .so link only if enableShared is set to true
Date: Fri, 14 Oct 2022 13:02:28 +0000
Message-ID: <195969.patch.3014ff342486@nixpkgs.nixlore.dev>
In-Reply-To: <195969@nixpkgs.nixlore.dev>
References: <195969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195969/commits/3014ff34248616367382ae19140bc6bff4c03a45
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/musl/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index bef1fa6e33a6..72272a94a53d 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -37,6 +37,7 @@ let
       then "i386"
       else null;
 
+  enableShared = !(stdenv.hostPlatform.isx86_32 && stdenv.hostPlatform.useLLVM);
 in
 stdenv.mkDerivation rec {
   pname = "musl";
@@ -78,7 +79,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional stdenv.hostPlatform.isPower "-mlong-double-64";
 
   configureFlags = [
-    "--enable-shared"
+    (lib.enableFeature enableShared "shared")
     "--enable-static"
     "--enable-debug"
     "--enable-wrapper=all"
@@ -132,9 +133,10 @@ stdenv.mkDerivation rec {
       -L$out/lib -Wl,-rpath=$out/lib \
       -lc \
       -B $out/lib \
-      -Wl,-dynamic-linker=$(ls $out/lib/ld-*)
-  '' + lib.optionalString (arch != null) ''
-    # Create 'libc.musl-$arch' symlink
+      ${lib.optionalString (enableShared) "-Wl,-dynamic-linker=$(ls $out/lib/ld-*)"}
+  ''
+  # Create 'libc.musl-$arch' symlink
+  + lib.optionalString (arch != null && enableShared) ''
     ln -rs $out/lib/libc.so $out/lib/libc.musl-${arch}.so.1
   '' + lib.optionalString useBSDCompatHeaders ''
     install -D ${queue_h} $dev/include/sys/queue.h
