From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbuffer: add gcc to LD_LIBRARY_PATH
Date: Sun, 29 Jan 2023 22:52:29 +0000
Message-ID: <213464.patch.95596093082c@nixpkgs.nixlore.dev>
In-Reply-To: <213464@nixpkgs.nixlore.dev>
References: <213464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213464/commits/95596093082c7357feda12c9d3addb0b040b2ad7
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #213453
---
 pkgs/tools/misc/mbuffer/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/mbuffer/default.nix b/pkgs/tools/misc/mbuffer/default.nix
index c7f14cf6a582..841a5b9df866 100644
--- a/pkgs/tools/misc/mbuffer/default.nix
+++ b/pkgs/tools/misc/mbuffer/default.nix
@@ -2,7 +2,9 @@
 , stdenv
 , fetchurl
 , openssl
+, makeWrapper
 , which
+, gcc-unwrapped
 }:
 
 stdenv.mkDerivation rec {
@@ -18,9 +20,16 @@ stdenv.mkDerivation rec {
     openssl
   ];
   nativeBuildInputs = [
+    makeWrapper
     which
   ];
 
+  postFixup = ''
+    # Fix missing libgcc_s.so.1 (needed for cross-compiled binaries).
+    wrapProgram "$out/bin/mbuffer" \
+      --prefix LD_LIBRARY_PATH ":" "${lib.makeLibraryPath [ gcc-unwrapped ]}"
+  '';
+
   doCheck = true;
 
   meta = with lib; {
