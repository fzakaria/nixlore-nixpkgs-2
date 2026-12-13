From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sexpp: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 22:00:55 +0000
Message-ID: <602069.patch.0e6e4a59001d@nixpkgs.nixlore.dev>
In-Reply-To: <602069@nixpkgs.nixlore.dev>
References: <602069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602069/commits/0e6e4a59001d4e4e1f77a5b5bfb4451cd12a41d7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sexpp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sexpp/package.nix b/pkgs/by-name/se/sexpp/package.nix
index 93469b073041..05ceb3288bcd 100644
--- a/pkgs/by-name/se/sexpp/package.nix
+++ b/pkgs/by-name/se/sexpp/package.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     zlib
     bzip2
+    gtest # Needed at configure time by WITH_SEXP_TESTS
   ];
 
   cmakeFlags = [
@@ -34,9 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DWITH_SANITIZERS=off"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
-    gtest
     pkg-config
   ];
 
