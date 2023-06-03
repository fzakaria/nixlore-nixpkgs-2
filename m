From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dtc: remove postFixup as meson installs the dylib properly
Date: Sat, 03 Jun 2023 13:04:24 +0000
Message-ID: <235761.patch.056ba21462ab@nixpkgs.nixlore.dev>
In-Reply-To: <235761@nixpkgs.nixlore.dev>
References: <235761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235761/commits/056ba21462ab2e14af04be7500df24c676c662b3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit 54216d1f5a51d00dd18c4a2817d008f27657d54d)
---
 pkgs/development/compilers/dtc/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
index 04c56d0d4253..44d98d8e36bd 100644
--- a/pkgs/development/compilers/dtc/default.nix
+++ b/pkgs/development/compilers/dtc/default.nix
@@ -86,10 +86,6 @@ stdenv.mkDerivation rec {
     (lib.mesonBool "tests" doCheck)
   ];
 
-  postFixup = lib.optionalString stdenv.isDarwin ''
-    install_name_tool -id $out/lib/libfdt.dylib $out/lib/libfdt-${version}.dylib
-  '';
-
   # Checks are broken on aarch64 darwin
   # https://github.com/NixOS/nixpkgs/pull/118700#issuecomment-885892436
   doCheck = !stdenv.isDarwin;
