From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: increase test timeout
Date: Tue, 04 Jul 2023 09:26:49 +0000
Message-ID: <241450.patch.6c6abbacd3c8@nixpkgs.nixlore.dev>
In-Reply-To: <241450@nixpkgs.nixlore.dev>
References: <241450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241450/commits/6c6abbacd3c8d9e551149d69b055150d791aff64
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default timeout is 1500.  We've been seeing consistent timeouts on
builders under high load.  Let's see if this helps.

Link: https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1611387839
Fixes: https://github.com/NixOS/nixpkgs/pull/240660
---
 pkgs/development/libraries/openexr/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
index 38e0fadd0738..048d91432b53 100644
--- a/pkgs/development/libraries/openexr/default.nix
+++ b/pkgs/development/libraries/openexr/default.nix
@@ -48,7 +48,9 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  cmakeFlags = lib.optional stdenv.hostPlatform.isStatic "-DCMAKE_SKIP_RPATH=ON";
+  cmakeFlags = [
+    "-DCMAKE_CTEST_ARGUMENTS=--timeout;3600"
+  ] ++ lib.optional stdenv.hostPlatform.isStatic "-DCMAKE_SKIP_RPATH=ON";
 
   nativeBuildInputs = [ cmake ];
   propagatedBuildInputs = [ ilmbase zlib ];
