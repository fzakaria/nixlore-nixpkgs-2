From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/72] haskellPackages.spreadsheet: Add executableHaskellDepends for examples
Date: Thu, 20 Apr 2023 15:31:49 +0000
Message-ID: <227288.patch.10a925042587@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288/commits/10a925042587729fa4265afc342098ccd4200497
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index daedee132a88..c58e4ae798ee 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -181,7 +181,9 @@ self: super: builtins.intersectAttrs super {
       executableHaskellDepends = [self.optparse-applicative self.soxlib];
     }) super.audacity);
   med-module = enableCabalFlag "buildExamples" super.med-module;
-  spreadsheet = enableCabalFlag "buildExamples" super.spreadsheet;
+  spreadsheet = enableCabalFlag "buildExamples" (overrideCabal (drv: {
+      executableHaskellDepends = [self.optparse-applicative self.shell-utility];
+    }) super.spreadsheet);
 
   # fix errors caused by hardening flags
   epanet-haskell = disableHardening ["format"] super.epanet-haskell;
