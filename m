From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.haskeline_0_8_0_0: add dontCheck
Date: Mon, 27 Jul 2020 08:38:33 +0000
Message-ID: <93957.patch.02fb63dcadd9@nixpkgs.nixlore.dev>
In-Reply-To: <93957@nixpkgs.nixlore.dev>
References: <93957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93957/commits/02fb63dcadd91e6cec89dfb4aabede7b94ad4912
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testsuite is trying to access executable which is part of the package
being built.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8810444cce64..dc5ce78461d6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1451,4 +1451,7 @@ self: super: {
     };
   };
 
+  # Testsuite trying to run `which haskeline-examples-Test`
+  haskeline_0_8_0_0 = dontCheck super.haskeline_0_8_0_0;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
