From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] cosmopolitan: remove redundant fix
Date: Tue, 29 Mar 2022 16:09:11 +0000
Message-ID: <166277.patch.d1eb392e95c2@nixpkgs.nixlore.dev>
In-Reply-To: <166277@nixpkgs.nixlore.dev>
References: <166277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166277/commits/d1eb392e95c2ec286162bd567c5e15d8fdc1a855
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the shebangs issue has been fixed upstream in https://github.com/jart/cosmopolitan/commit/f721d61b54f9b5dab6743edc289f185869363255
---
 pkgs/development/libraries/cosmopolitan/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
index 39443a77d9fb..6e3140fa5f0f 100644
--- a/pkgs/development/libraries/cosmopolitan/default.nix
+++ b/pkgs/development/libraries/cosmopolitan/default.nix
@@ -22,10 +22,6 @@ stdenv.mkDerivation rec {
   dontConfigure = true;
   dontFixup = true;
 
-  postPatch = ''
-    patchShebangs build/
-  '';
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/{include,lib}
