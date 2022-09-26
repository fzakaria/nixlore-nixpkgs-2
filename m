From: "Yang, Bo" <atry@fb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add `stdenv.cc.libcxx` to detect the standard C++ library
Date: Mon, 26 Sep 2022 19:59:21 +0000
Message-ID: <193086.patch.b51302ed47ad@nixpkgs.nixlore.dev>
In-Reply-To: <193086@nixpkgs.nixlore.dev>
References: <193086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193086/commits/b51302ed47ad40536050c41f4bf021a0076fe3d0
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index ec6bd7855972..d976b79febed 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -146,7 +146,7 @@ stdenv.mkDerivation {
     # Binutils, and Apple's "cctools"; "bintools" as an attempt to find an
     # unused middle-ground name that evokes both.
     inherit bintools;
-    inherit libc nativeTools nativeLibc nativePrefix isGNU isClang;
+    inherit libc libcxx nativeTools nativeLibc nativePrefix isGNU isClang;
 
     emacsBufferSetup = pkgs: ''
       ; We should handle propagation here too
