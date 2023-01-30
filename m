From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/61] talon: patch openssl version in *.so files
Date: Mon, 30 Jan 2023 10:02:42 +0000
Message-ID: <213532.patch.08478c1ec41e@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/08478c1ec41ebb92bf427d7688a304e0546a33c0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../accessibility/talon/default.nix             | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/accessibility/talon/default.nix b/pkgs/applications/accessibility/talon/default.nix
index 19bfaccb0f87..a14b903ba9f3 100644
--- a/pkgs/applications/accessibility/talon/default.nix
+++ b/pkgs/applications/accessibility/talon/default.nix
@@ -258,17 +258,22 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/applications
     mkdir -p $out/opt/talon
 
+    # openssl.out provides: libcrypto.so  libcrypto.so.3  libssl.so  libssl.so.3
+    # but talon requires: libssl.so.1.1  libcrypto.so.1.1
+    for f in \
+      talon \
+      resources/python/lib/python3.9/lib-dynload/*.so
+    do
+      patchelf $f \
+        --replace-needed libssl.so.1.1 libssl.so \
+        --replace-needed libcrypto.so.1.1 libcrypto.so
+    done
+
     # copy binaries
     cp talon $out/bin
     ${if useBinarySkiaSharp then "cp lib/libSkiaSharp.so $out/lib" else ""}
     ${if useBinaryWav2letter then "cp lib/libw2l-o.so $out/lib" else ""}
 
-    # openssl.out provides: libcrypto.so  libcrypto.so.3  libssl.so  libssl.so.3
-    # but talon requires: libssl.so.1.1  libcrypto.so.1.1
-    patchelf $out/bin/talon \
-      --replace-needed libssl.so.1.1 libssl.so \
-      --replace-needed libcrypto.so.1.1 libcrypto.so
-
     #rm -rf resources/python
     cp -r resources $out/opt/talon/resources
 
