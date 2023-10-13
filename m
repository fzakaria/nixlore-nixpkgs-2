From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/53] sol2: use finalAttrs to reference version
Date: Fri, 13 Oct 2023 15:15:55 +0000
Message-ID: <260905.patch.ee21c7eb76c0@nixpkgs.nixlore.dev>
In-Reply-To: <260905@nixpkgs.nixlore.dev>
References: <260905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260905/commits/ee21c7eb76c066628e8b98f8aef97d8e61e1376c
X-GitHub-Login: ryantm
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
