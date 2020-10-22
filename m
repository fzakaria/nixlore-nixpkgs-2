From: "Caleb Land" <caleb@land.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/xmlsec/default.nix
Date: Thu, 22 Oct 2020 03:08:05 +0000
Message-ID: <101319.patch.35ad59a0cab4@nixpkgs.nixlore.dev>
In-Reply-To: <101319@nixpkgs.nixlore.dev>
References: <101319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101319/commits/35ad59a0cab4966673a3fe74f4c2b65a79f5c3c8
X-GitHub-Login: caleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/development/libraries/xmlsec/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/xmlsec/default.nix b/pkgs/development/libraries/xmlsec/default.nix
index 624ffbfb631b..6b3468e5d57c 100644
--- a/pkgs/development/libraries/xmlsec/default.nix
+++ b/pkgs/development/libraries/xmlsec/default.nix
@@ -16,8 +16,7 @@ stdenv.mkDerivation {
 
   patches = [
     ./lt_dladdsearchdir.patch
-    ./remove_bsd_base64_decode_flag.patch
-  ];
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [ ./remove_bsd_base64_decode_flag.patch ];
   postPatch = ''
     substituteAllInPlace src/dl.c
   '';
