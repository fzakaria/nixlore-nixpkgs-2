From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdigidocpp: enable multiple outputs
Date: Thu, 02 Jun 2022 19:40:09 +0000
Message-ID: <175991.patch.134036f642a7@nixpkgs.nixlore.dev>
In-Reply-To: <175991@nixpkgs.nixlore.dev>
References: <175991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175991/commits/134036f642a7f3ba9efeab509727c0989458b02b
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves digidoc-tool (2MB) out of the runtime closure of qdigidoc.
---
 pkgs/development/libraries/libdigidocpp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
index 94254b936658..984b81790231 100644
--- a/pkgs/development/libraries/libdigidocpp/default.nix
+++ b/pkgs/development/libraries/libdigidocpp/default.nix
@@ -17,10 +17,12 @@ stdenv.mkDerivation rec {
     xml-security-c xsd zlib xalanc
   ];
 
+  outputs = [ "out" "lib" "dev" "bin" ];
+
   # replace this hack with a proper cmake variable or environment variable
   # once https://github.com/open-eid/cmake/pull/34 (or #35) gets merged.
   postInstall = ''
-    wrapProgram $out/bin/digidoc-tool \
+    wrapProgram $bin/bin/digidoc-tool \
       --prefix LD_LIBRARY_PATH : ${opensc}/lib/pkcs11/
   '';
 
