From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.cc-wrapper: disable static compilation macOS
Date: Mon, 14 Dec 2020 19:54:45 +0000
Message-ID: <106925.patch.b39dd890acde@nixpkgs.nixlore.dev>
In-Reply-To: <106925@nixpkgs.nixlore.dev>
References: <106925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106925/commits/b39dd890acdef42e944a9cb9184fe63331dfbb3c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS does not support this
---
 pkgs/test/cc-wrapper/default.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index 141a5320ef53..fae3448c44c6 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -30,14 +30,17 @@ in stdenv.mkDerivation {
       ./core-foundation-check
     ''}
 
-    printf "checking whether compiler builds valid static C binaries... " >&2
-    $CC ${staticLibc} -static -o cc-static ${./cc-main.c}
-    ./cc-static
-    # our glibc does not have pie enabled yet.
-    ${optionalString (stdenv.hostPlatform.isMusl && stdenv.cc.isGNU) ''
-      printf "checking whether compiler builds valid static pie C binaries... " >&2
-      $CC ${staticLibc} -static-pie -o cc-static-pie ${./cc-main.c}
-      ./cc-static-pie
+
+    ${optionalString (!stdenv.isDarwin) ''
+      printf "checking whether compiler builds valid static C binaries... " >&2
+      $CC ${staticLibc} -static -o cc-static ${./cc-main.c}
+      ./cc-static
+      # our glibc does not have pie enabled yet.
+      ${optionalString (stdenv.hostPlatform.isMusl && stdenv.cc.isGNU) ''
+        printf "checking whether compiler builds valid static pie C binaries... " >&2
+        $CC ${staticLibc} -static-pie -o cc-static-pie ${./cc-main.c}
+        ./cc-static-pie
+      ''}
     ''}
 
     printf "checking whether compiler uses NIX_CFLAGS_COMPILE... " >&2
