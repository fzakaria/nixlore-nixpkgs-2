From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/80] Merge #210961: libepoxy: disable more cgl tests on x86_64-darwin
Date: Tue, 10 Jan 2023 16:46:49 +0000
Message-ID: <210066.patch.118e23d64e75@nixpkgs.nixlore.dev>
In-Reply-To: <210066@nixpkgs.nixlore.dev>
References: <210066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210066/commits/118e23d64e751c80021d59d49c026c8ed3d9e3e8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 978d992880115da251d40bba10498e72e3adae02)
https://hydra.nixos.org/build/205231923
No idea how the issue originates; it doesn't seem
like anyone's willing to investigate this deeper.
---
 pkgs/development/libraries/libepoxy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index 348fbfee7b84..196ac1afaae5 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -56,10 +56,13 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = lib.optionalString x11Support ''-DLIBGL_PATH="${getLib libGL}/lib"'';
 
-  # cgl_epoxy_api fails in darwin sandbox and on Hydra (because it's headless?)
+  # cgl_core and cgl_epoxy_api fail in darwin sandbox and on Hydra (because it's headless?)
   preCheck = lib.optionalString stdenv.isDarwin ''
     substituteInPlace ../test/meson.build \
       --replace "[ 'cgl_epoxy_api', [ 'cgl_epoxy_api.c' ] ]," ""
+  '' + lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) ''
+    substituteInPlace ../test/meson.build \
+      --replace "[ 'cgl_core', [ 'cgl_core.c' ] ]," ""
   '';
 
   doCheck = true;
