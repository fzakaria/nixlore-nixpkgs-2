From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] haskellPackages.hledger_1_24_1: init at 1.24.1
Date: Tue, 21 Dec 2021 14:28:39 +0000
Message-ID: <151578.patch.c9763c1519a2@nixpkgs.nixlore.dev>
In-Reply-To: <151578@nixpkgs.nixlore.dev>
References: <151578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151578/commits/c9763c1519a21fdf6154b78d81ed6dc060d99905
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskellPackages.hledger-lib_1_24_1: init at 1.24.1
haskellPackages.hledger_1_24: remove at 1.24
haskellPackages.hledger-lib_1_24: remove at 1.24

hledger-check-fancyassertions: build using hledger-lib 1.24.1
---
 .../office/hledger-check-fancyassertions/default.nix        | 2 +-
 pkgs/development/haskell-modules/configuration-common.nix   | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/hledger-check-fancyassertions/default.nix b/pkgs/applications/office/hledger-check-fancyassertions/default.nix
index 3b0b1df16450..07ec94181293 100644
--- a/pkgs/applications/office/hledger-check-fancyassertions/default.nix
+++ b/pkgs/applications/office/hledger-check-fancyassertions/default.nix
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation rec {
     "hledger-check-fancyassertions"
     {
       libraries = with haskellPackages; [
-        base base-compat base-compat-batteries filepath hledger-lib_1_24
+        base base-compat base-compat-batteries filepath hledger-lib_1_24_1
         megaparsec microlens optparse-applicative string-qq text time
         transformers
       ];
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 43c133992a2d..2b2b0a08c2ca 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -863,7 +863,7 @@ self: super: {
     super.hledger-lib;
 
   # hledger-lib 1.24 depends on doctest >= 0.18
-  hledger-lib_1_24 = super.hledger-lib_1_24.override {
+  hledger-lib_1_24_1 = super.hledger-lib_1_24_1.override {
     doctest = self.doctest_0_18_2;
   };
 
@@ -2118,8 +2118,8 @@ self: super: {
   });
 
   # These should be updated in lockstep
-  hledger_1_24 = super.hledger_1_24.override {
-    hledger-lib = self.hledger-lib_1_24;
+  hledger_1_24_1 = super.hledger_1_24_1.override {
+    hledger-lib = self.hledger-lib_1_24_1;
   };
 
   # Needs brick > 0.64
