From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add missing build yajl step
Date: Wed, 17 Nov 2021 18:43:28 +0000
Message-ID: <146419.patch.482922235287@nixpkgs.nixlore.dev>
In-Reply-To: <146419@nixpkgs.nixlore.dev>
References: <146419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146419/commits/482922235287f0f4ed776103bc2f43a16539243b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oil/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
index a03338ea43b0..bbdc6ba5c894 100644
--- a/pkgs/shells/oil/default.nix
+++ b/pkgs/shells/oil/default.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation {
   '';
 
   buildPhase = ''
+    build/dev.sh yajl
     make _bin/oil.ovm-dbg -J$NIX_BUILD_CORES
     make _release/oil.tar -J$NIX_BUILD_CORES
   '';
