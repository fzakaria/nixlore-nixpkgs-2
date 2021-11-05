From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/57] haskellPackages.hledger_1_23: override hledger-lib dependency version
Date: Fri, 05 Nov 2021 06:45:27 +0000
Message-ID: <144707.patch.62ecf444fe8c@nixpkgs.nixlore.dev>
In-Reply-To: <144707@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707/commits/62ecf444fe8c0f2d396754e72b705eabc991d843
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4b8803ff7315..09a9779518f8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2067,4 +2067,9 @@ EOT
     excludes = [ "stack.yaml" "package.yaml" "hadolint.cabal" ];
   });
 
+  # These should be updated in lockstep
+  hledger_1_23 = super.hledger_1_23.override {
+    hledger-lib = self.hledger-lib_1_23;
+  };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
