From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ekam: set PARALLEL=$NIX_BUILD_CORES during build
Date: Sat, 09 Oct 2021 02:44:49 +0000
Message-ID: <141064.patch.84e4e9a7e564@nixpkgs.nixlore.dev>
In-Reply-To: <141064@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064/commits/84e4e9a7e5644ddcda3a31520b0a8faa70203415
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/ekam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
index 83584e25d646..2501e90ca4b9 100644
--- a/pkgs/development/tools/build-managers/ekam/default.nix
+++ b/pkgs/development/tools/build-managers/ekam/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   # See: https://nixos.wiki/wiki/Development_environment_with_nix-shell#Troubleshooting
   buildPhase = ''
     unset NIX_ENFORCE_PURITY
-    make
+    make PARALLEL=$NIX_BUILD_CORES
   '';
 
   installPhase = ''
