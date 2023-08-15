From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buck2: propagate name for fetchurl
Date: Tue, 15 Aug 2023 01:26:51 +0000
Message-ID: <249234.patch.fe6b83fce894@nixpkgs.nixlore.dev>
In-Reply-To: <249234@nixpkgs.nixlore.dev>
References: <249234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249234/commits/fe6b83fce894f97705dd6a184dcacb7bc8ea6d20
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes names in the nix store more obvious, i.e. `buck2-prelude-$VERSION`
when looking at the `buck2.prelude` passthru.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/tools/build-managers/buck2/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/buck2/default.nix b/pkgs/development/tools/build-managers/buck2/default.nix
index d307d848812e..517ec878a05b 100644
--- a/pkgs/development/tools/build-managers/buck2/default.nix
+++ b/pkgs/development/tools/build-managers/buck2/default.nix
@@ -36,17 +36,19 @@ let
   buck2-version = "2023-08-15";
   src =
     let
+      name = "buck2-${buck2-version}-${suffix}.zst";
       hash = allHashes."${stdenv.hostPlatform.system}";
       url = "https://github.com/facebook/buck2/releases/download/${buck2-version}/buck2-${suffix}.zst";
-    in fetchurl { inherit url hash; };
+    in fetchurl { inherit name url hash; };
 
   # compatible version of buck2 prelude; a git revision in the buck2-prelude repository
   buck2-prelude = "40d6fffd01f224d25a62d982f4a3f00b275a5677";
   prelude-src =
     let
+      name = "buck2-prelude-${buck2-version}.tar.gz";
       hash = allHashes."_prelude";
       url = "https://github.com/facebook/buck2-prelude/archive/${buck2-prelude}.tar.gz";
-    in fetchurl { inherit url hash; };
+    in fetchurl { inherit name url hash; };
 
 in
 stdenv.mkDerivation rec {
