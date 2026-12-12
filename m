From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dwarfs: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:42:31 +0000
Message-ID: <601565.patch.6c7d74f808d1@nixpkgs.nixlore.dev>
In-Reply-To: <601565@nixpkgs.nixlore.dev>
References: <601565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601565/commits/6c7d74f808d14de47a1784c9feaea975b6e2bc74
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwarfs/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwarfs/package.nix b/pkgs/by-name/dw/dwarfs/package.nix
index 60013265ed37..b34e29002151 100644
--- a/pkgs/by-name/dw/dwarfs/package.nix
+++ b/pkgs/by-name/dw/dwarfs/package.nix
@@ -57,11 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-DWITH_TESTS=ON"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bison
     cmake
     pkg-config
-    range-v3 # header-only library
     ronn
     (python3.withPackages (ps: [ ps.mistletoe ])) # for man pages
   ];
@@ -70,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     # dwarfs
     parallel-hashmap
     nlohmann_json
+    range-v3 # header-only library
     boost
     brotli
     flac # optional; allows automatic audio compression
@@ -92,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
-  nativeCheckInputs = [
+  checkInputs = [
     # https://github.com/mhx/dwarfs/issues/188#issuecomment-1907574427
     # `dwarfs` sets C++20 as the minimum, see
     #     https://github.com/mhx/dwarfs/blob/2cb5542a5d4274225c5933370adcf00035f6c974/CMakeLists.txt#L129
