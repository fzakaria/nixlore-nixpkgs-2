From: "Maisem Ali" <maisem@tailscale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] address comments
Date: Tue, 27 Apr 2021 17:36:14 +0000
Message-ID: <120903.patch.944b06bbbd2d@nixpkgs.nixlore.dev>
In-Reply-To: <120903@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903/commits/944b06bbbd2d156c5c792d17e0f90ba41207f1d3
X-GitHub-Login: maisem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index a877e9675873..7ddbdea1c08b 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -31,9 +31,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ sconsPackages.scons_3_1_2 ];
   buildInputs = [ zlib libiconv ];
 
-  preBuild = (if stdenv.isLinux then ''
+  preBuild = lib.optionalString stdenv.isLinux ''
     sconsFlagsArray+=("PATH=$PATH")
-  '' else "") + ''
+  '' + ''
     mkdir -p $out/tmp/include
     cp ${zlib.dev}/include/* $out/tmp/include
     cp ${libiconv}/include/* $out/tmp/include
