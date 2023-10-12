From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sol2: use finalAttrs to reference version
Date: Thu, 12 Oct 2023 20:20:56 +0000
Message-ID: <260759.patch.d986e93072a3@nixpkgs.nixlore.dev>
In-Reply-To: <260759@nixpkgs.nixlore.dev>
References: <260759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260759/commits/d986e93072a3e5eb4d435e2268a13cd441dff19d
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sol2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/sol2/default.nix b/pkgs/development/libraries/sol2/default.nix
index c086d37e6c32..5ec615942545 100644
--- a/pkgs/development/libraries/sol2/default.nix
+++ b/pkgs/development/libraries/sol2/default.nix
@@ -4,13 +4,13 @@
 , cmake
 , lua
 }:
-stdenv.mkDerivation rec{
+stdenv.mkDerivation (finalAttrs: {
   pname = "sol2";
   version = "3.3.1";
   src = fetchFromGitHub {
     owner = "ThePhD";
     repo = "sol2";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-7QHZRudxq3hdsfEAYKKJydc4rv6lyN6UIt/2Zmaejx8=";
   };
 
@@ -33,4 +33,4 @@ stdenv.mkDerivation rec{
     license = licenses.mit;
     maintainers = with maintainers; [ mrcjkb ];
   };
-}
+})
