From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.autoapply: fix build
Date: Wed, 26 Aug 2020 09:47:48 +0000
Message-ID: <96355.patch.6b46d80113cb@nixpkgs.nixlore.dev>
In-Reply-To: <96355@nixpkgs.nixlore.dev>
References: <96355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96355/commits/6b46d80113cbac666137948d3c53e6bec07daf97
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Don't run broken tests
- Depend on correct version of th-desugar
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 131ad6ede3eb..a59eb3312202 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1444,6 +1444,12 @@ self: super: {
   # So let's not go there any just disable the tests altogether.
   hspec-core = dontCheck super.hspec-core;
 
+  # Missing a file required for tests in 0.4, fixed in 0.4.1
+  # Also use correct dependency
+  autoapply = dontCheck (super.autoapply.override {
+    th-desugar = self.th-desugar_1_11;
+  });
+
   # INSERT NEW OVERRIDES ABOVE THIS LINE
 
 } // (let
