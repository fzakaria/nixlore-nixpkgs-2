From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastcdr: 2.0.0 -> 2.1.0
Date: Mon, 09 Oct 2023 17:07:46 +0000
Message-ID: <260019.patch.eae8afb091c5@nixpkgs.nixlore.dev>
In-Reply-To: <260019@nixpkgs.nixlore.dev>
References: <260019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260019/commits/eae8afb091c51bb029494ec456f2634ef29783f1
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eProsima/Fast-CDR/releases/tag/v2.1.0
---
 pkgs/development/libraries/fastcdr/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fastcdr/default.nix b/pkgs/development/libraries/fastcdr/default.nix
index e5b29158bbea..b5372514e542 100644
--- a/pkgs/development/libraries/fastcdr/default.nix
+++ b/pkgs/development/libraries/fastcdr/default.nix
@@ -6,17 +6,18 @@
 , withDocs ? true
 , doxygen
 , graphviz-nox
+, nix-update-script
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastcdr";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "eProsima";
     repo = "Fast-CDR";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Pe1h8dHS+wWql0oimfPlLHvXbgLEo2kiRNKMD8EvNZ0=";
+    hash = "sha256-tYDVQ3165k1L0tJZxZtm/en6pn9m1MvuDHgs0KBsfnY=";
   };
 
   patches = [
@@ -41,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkInputs = [ gtest ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://github.com/eProsima/Fast-CDR";
     description = "Serialization library for OMG's Common Data Representation (CDR)";
