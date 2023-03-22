From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libpg_query: avoid hard-coding dynamic library file extensions
Date: Wed, 22 Mar 2023 17:48:59 +0000
Message-ID: <222575.patch.0c355fe2d173@nixpkgs.nixlore.dev>
In-Reply-To: <222575@nixpkgs.nixlore.dev>
References: <222575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222575/commits/0c355fe2d1736bf1b910f42a1490836bec1b038e
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpg_query/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libpg_query/default.nix b/pkgs/development/libraries/libpg_query/default.nix
index 59801a029cf4..1335eb3579d7 100644
--- a/pkgs/development/libraries/libpg_query/default.nix
+++ b/pkgs/development/libraries/libpg_query/default.nix
@@ -18,10 +18,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -Dm644 -t $out/lib libpg_query.a
     install -Dm644 -t $out/include pg_query.h
-  '' + lib.optionalString stdenv.isLinux ''
-    install -Dm644 -t $out/lib libpg_query.so
-  '' + lib.optionalString stdenv.isDarwin ''
-    install -Dm644 -t $out/lib libpg_query.dylib
+    install -Dm644 -t $out/lib libpg_query${stdenv.hostPlatform.extensions.sharedLibrary}
   '';
 
   doCheck = true;
