From: "Kenji Maillard" <kenji@maillard.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] metacoq does not handle case insensitive filesystems ?
Date: Thu, 03 Mar 2022 14:49:20 +0000
Message-ID: <162639.patch.c248aebf8771@nixpkgs.nixlore.dev>
In-Reply-To: <162639@nixpkgs.nixlore.dev>
References: <162639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162639/commits/c248aebf87719b3fad2311bd439ae47a30a597f9
X-GitHub-Login: kyoDralliam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/metacoq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
index 62ad27c81bdc..23abcf6b27da 100644
--- a/pkgs/development/coq-modules/metacoq/default.nix
+++ b/pkgs/development/coq-modules/metacoq/default.nix
@@ -46,10 +46,10 @@ let
           patchShebangs ./template-coq/update_plugin.sh
           patchShebangs ./template-coq/gen-src/to-lower.sh
           patchShebangs ./pcuic/clean_extraction.sh
-          patchShebangs ./pcuic/theories/replace.sh
           patchShebangs ./safechecker/clean_extraction.sh
           patchShebangs ./erasure/clean_extraction.sh
           echo "CAMLFLAGS+=-w -60 # Unused module" >> ./safechecker/Makefile.plugin.local
+          sed -i -e 's/mv $i $newi;/mv $i tmp; mv tmp $newi;/' ./template-coq/gen-src/to-lower.sh ./pcuic/clean_extraction.sh ./safechecker/clean_extraction.sh ./erasure/clean_extraction.sh
         '' ;
 
         configurePhase = optionalString (package == "all") pkgallMake + ''
