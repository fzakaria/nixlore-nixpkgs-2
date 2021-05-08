From: "birlorg" <python@birl.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] spiped: 1.5.0 -> 1.6.1
Date: Sat, 08 May 2021 20:26:20 +0000
Message-ID: <122237.patch.a3f27b548233@nixpkgs.nixlore.dev>
In-Reply-To: <122237@nixpkgs.nixlore.dev>
References: <122237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122237/commits/a3f27b548233e75d5ee2a6dded2c84fd72dff74b
X-GitHub-Login: birlorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix changes per @r-rmcgibbo
---
 pkgs/tools/networking/spiped/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/spiped/default.nix b/pkgs/tools/networking/spiped/default.nix
index 04fc1129a25a..d534f00ad402 100644
--- a/pkgs/tools/networking/spiped/default.nix
+++ b/pkgs/tools/networking/spiped/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace libcperciva/cpusupport/Build/cpusupport.sh \
       --replace "dirname" "${coreutils}/bin/dirname" \
       --replace "2>/dev/null" "2>stderr.log"
@@ -27,8 +27,10 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/share/man/man1
     make install BINDIR=$out/bin MAN1DIR=$out/share/man/man1
+    runHook postInstall
   '';
 
   meta = {
