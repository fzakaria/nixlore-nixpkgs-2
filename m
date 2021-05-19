From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/73] haskellPackages.lsp-test: disable test suite again
Date: Wed, 19 May 2021 12:43:23 +0000
Message-ID: <123682.patch.eb196dea43b1@nixpkgs.nixlore.dev>
In-Reply-To: <123682@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682/commits/eb196dea43b1771b8452e242b4f8cdfccf4f64ad
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `dontCheck` override accidentally when cleaning up eval
errors.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 959409531a13..71ffe167fb42 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1944,4 +1944,7 @@ EOT
     testTarget = "test --test-options='-p \"!/[NOCI]/\"'";
   };
 
+  # Tests require to run a binary which isn't built
+  lsp-test = dontCheck super.lsp-test;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
