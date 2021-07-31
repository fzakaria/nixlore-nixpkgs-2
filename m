From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmp: fix cross compilation to windows
Date: Sat, 31 Jul 2021 04:14:32 +0000
Message-ID: <132188.patch.c1bc3f3eba06@nixpkgs.nixlore.dev>
In-Reply-To: <132188@nixpkgs.nixlore.dev>
References: <132188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132188/commits/c1bc3f3eba0670add128c99e78a6cc1b3959c147
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/6.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index 177c15670526..d87ccbd39120 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -48,6 +48,10 @@ let self = stdenv.mkDerivation rec {
     ++ optional (!withStatic && stdenv.hostPlatform.isWindows) "--disable-static --enable-shared"
     ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "--disable-assembly";
 
+  # Required for "undefined reference to __memset_chk" error
+  # see https://github.com/msys2/MINGW-packages-dev/pull/6
+  NIX_LDFLAGS = lib.optionalString stdenv.targetPlatform.isWindows "-lssp";
+
   doCheck = true; # not cross;
 
   dontDisableStatic = withStatic;
