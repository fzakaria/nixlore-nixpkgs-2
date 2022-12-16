From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hls-pragmas-plugin: disable tests
Date: Fri, 16 Dec 2022 13:34:16 +0000
Message-ID: <206402.patch.f41db5a1b77d@nixpkgs.nixlore.dev>
In-Reply-To: <206402@nixpkgs.nixlore.dev>
References: <206402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206402/commits/f41db5a1b77dfe72229466cd4a6fe3dac401c4d2
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8499e53d26d0..097200f608f2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1356,6 +1356,9 @@ self: super: {
     hlint = enableCabalFlag "ghc-lib" lsuper.hlint;
   });
 
+  # Tests fail on Hydra sometimes: https://github.com/NixOS/nixpkgs/pull/205902#issuecomment-1354727975
+  hls-pragmas-plugin = dontCheck super.hls-pragmas-plugin;
+
   # For -f-auto see cabal.project in haskell-language-server.
   ghc-lib-parser-ex = addBuildDepend self.ghc-lib-parser (disableCabalFlag "auto" super.ghc-lib-parser-ex);
 
