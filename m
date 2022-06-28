From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] brunsli: fix building on darwin
Date: Tue, 28 Jun 2022 04:24:28 +0000
Message-ID: <179406.patch.434f16a76492@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406/commits/434f16a76492b34b9b43271c65754d332e1fca58
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/brunsli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/brunsli/default.nix b/pkgs/development/libraries/brunsli/default.nix
index 119814eeecfd..03c9b02f7f9f 100644
--- a/pkgs/development/libraries/brunsli/default.nix
+++ b/pkgs/development/libraries/brunsli/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     rm -r third_party
+  '' + lib.optionalString stdenv.isDarwin ''
+    rm -r build
   '';
 
   nativeBuildInputs = [
