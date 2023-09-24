From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferm: use finalAttrs
Date: Sun, 24 Sep 2023 11:16:27 +0000
Message-ID: <257072.patch.503d679bc76a@nixpkgs.nixlore.dev>
In-Reply-To: <257072@nixpkgs.nixlore.dev>
References: <257072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257072/commits/503d679bc76a71ede15cf8db6cad1381572179a2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ferm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/ferm/default.nix b/pkgs/tools/networking/ferm/default.nix
index 518bb5c26daa..5a436a9e5f29 100644
--- a/pkgs/tools/networking/ferm/default.nix
+++ b/pkgs/tools/networking/ferm/default.nix
@@ -2,12 +2,12 @@
 
 let
   inherit (lib.versions) majorMinor;
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation (finalAttrs: {
   version = "2.7";
   pname = "ferm";
 
   src = fetchurl {
-    url = "http://ferm.foo-projects.org/download/${majorMinor version}/ferm-${version}.tar.xz";
+    url = "http://ferm.foo-projects.org/download/${majorMinor finalAttrs.version}/ferm-${finalAttrs.version}.tar.xz";
     sha256 = "sha256-wA2RDVOU5pZ1YI617g9QTVz9pB6ZCi2akbqsbfk+P5I=";
   };
 
@@ -43,4 +43,4 @@ in stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [mic92];
     platforms = lib.platforms.linux;
   };
-}
+})
