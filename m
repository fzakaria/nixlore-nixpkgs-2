From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] openmm: remove -lgcc from NIX_LDFLAGS
Date: Fri, 03 Mar 2023 22:38:27 +0000
Message-ID: <219425.patch.eea9614456fd@nixpkgs.nixlore.dev>
In-Reply-To: <219425@nixpkgs.nixlore.dev>
References: <219425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219425/commits/eea9614456fd9ed28d2f55523ff81a20a5b0ca4b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/chemistry/openmm/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/openmm/default.nix b/pkgs/development/libraries/science/chemistry/openmm/default.nix
index ad3bb4f6ecd0..2ad84249758a 100644
--- a/pkgs/development/libraries/science/chemistry/openmm/default.nix
+++ b/pkgs/development/libraries/science/chemistry/openmm/default.nix
@@ -78,9 +78,6 @@ stdenv.mkDerivation rec {
     "-DCMAKE_LIBRARY_PATH=${cudaPackages.cudatoolkit}/lib64/stubs"
   ];
 
-  # https://github.com/NixOS/nixpkgs/issues/201254
-  NIX_LDFLAGS = lib.optionalString (stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU) "-lgcc";
-
   postInstall = lib.strings.optionalString enablePython ''
       export OPENMM_LIB_PATH=$out/lib
       export OPENMM_INCLUDE_PATH=$out/include
