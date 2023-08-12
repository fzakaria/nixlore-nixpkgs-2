From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genpass: 0.5.1 -> 0.5.14
Date: Sat, 12 Aug 2023 02:26:59 +0000
Message-ID: <248619.patch.5873b652eee5@nixpkgs.nixlore.dev>
In-Reply-To: <248619@nixpkgs.nixlore.dev>
References: <248619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248619/commits/5873b652eee5eb9553199b3cf6f334768201e7e9
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/genpass/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/genpass/default.nix b/pkgs/tools/security/genpass/default.nix
index 9565bf80c950..8dc015ab36e7 100644
--- a/pkgs/tools/security/genpass/default.nix
+++ b/pkgs/tools/security/genpass/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchgit
 , rustPlatform
 , CoreFoundation
@@ -7,21 +8,21 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "genpass";
-  version = "0.5.1";
+  version = "0.5.27";
 
   src = fetchgit {
-    url = "https://git.sr.ht/~cyplo/genpass";
+    url = "https://git.cyplo.dev/cyplo/genpass.git";
     rev = "v${version}";
-    sha256 = "UyEgOlKtDyneRteN3jHA2BJlu5U1HFL8HA2MTQz5rns=";
+    hash = "sha256-XwbAeAeTPILxSV5f76jlpTBfBnX20WK4O1+jYalkKEY=";
   };
 
-  cargoSha256 = "ls3tzZ+gtZQlObmbtwJDq6N/f5nY+Ps7RL5R/fR5Vgg=";
+  cargoHash = "sha256-93XKQ7KdjCOrfs+6cgOvwYe9FBTxUFbQ0SUJhrpxQC0=";
 
   buildInputs = lib.optionals stdenv.isDarwin [ CoreFoundation libiconv Security ];
 
   meta = with lib; {
     description = "A simple yet robust commandline random password generator";
-    homepage = "https://sr.ht/~cyplo/genpass/";
+    homepage = "https://git.cyplo.dev/cyplo/genpass";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ cyplo ];
   };
