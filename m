From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cava: rec -> finallAttrs pattern
Date: Fri, 18 Aug 2023 20:19:38 +0000
Message-ID: <250025.patch.4e16dceec1f8@nixpkgs.nixlore.dev>
In-Reply-To: <250025@nixpkgs.nixlore.dev>
References: <250025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250025/commits/4e16dceec1f83001fa5279759657753bf367f96a
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index 4d199875232b..226da3a5695a 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -11,14 +11,14 @@
 , pkgconf
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cava";
   version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "karlstav";
     repo = "cava";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-W/2B9iTcO2F2vHQzcbg/6pYBwe+rRNfADdOiw4NY9Jk=";
   };
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
 
   preAutoreconf = ''
-    echo ${version} > version
+    echo ${finalAttrs.version} > version
   '';
 
   meta = with lib; {
@@ -48,4 +48,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     mainProgram = "cava";
   };
-}
+})
