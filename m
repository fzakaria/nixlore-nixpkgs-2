From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] brunsli: fix building on darwin
Date: Fri, 22 Jul 2022 22:55:10 +0000
Message-ID: <182516.patch.f88f7022ec44@nixpkgs.nixlore.dev>
In-Reply-To: <182516@nixpkgs.nixlore.dev>
References: <182516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182516/commits/f88f7022ec44dcab922f9c31831d2368c30bfd57
X-GitHub-Login: rtimush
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
