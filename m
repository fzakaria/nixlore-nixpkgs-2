From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] dolfin: parallelize installcheckPhase
Date: Sun, 07 Feb 2021 04:40:48 +0000
Message-ID: <112262.patch.e3cd0b969620@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/e3cd0b9696208fbc4638e412b5e1ca8ed708f21d
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dolfin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
index 58cd6f59e575..3add389f5c83 100644
--- a/pkgs/development/libraries/dolfin/default.nix
+++ b/pkgs/development/libraries/dolfin/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
 
   installCheckPhase = ''
     source $out/share/dolfin/dolfin.conf
-    make runtests
+    make runtests -j$NIX_BUILD_CORES
   '';
 
   meta = with lib; {
