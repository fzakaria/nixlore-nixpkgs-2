From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/43] haskellPackages.guardian: fix build by joining cabal-install overlay
Date: Sun, 12 Feb 2023 06:00:32 +0000
Message-ID: <215925.patch.9d78495066a7@nixpkgs.nixlore.dev>
In-Reply-To: <215925@nixpkgs.nixlore.dev>
References: <215925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215925/commits/9d78495066a70da40308658f05cedb11c3be1de1
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package depends on cabal-install and Cabal which need later versions
of a few packages than we have in our default package set.
---
 .../haskell-modules/configuration-common.nix     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fd3ed967c0d0..6ef78179918e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -41,9 +41,25 @@ self: super: {
     {
       cabal-install = super.cabal-install.overrideScope cabalInstallOverlay;
       cabal-install-solver = super.cabal-install-solver.overrideScope cabalInstallOverlay;
+
+      guardian = lib.pipe
+        # Needs cabal-install >= 3.8 /as well as/ matching Cabal
+        (super.guardian.overrideScope (self: super:
+          cabalInstallOverlay self super // {
+            # Needs at least path-io 1.8.0 due to canonicalizePath changes
+            path-io = self.path-io_1_8_0;
+          }
+        ))
+        [
+          # Tests need internet access (run stack)
+          dontCheck
+          # May as well…
+          (self.generateOptparseApplicativeCompletions [ "guardian" ])
+        ];
     }
   ) cabal-install
     cabal-install-solver
+    guardian
   ;
 
 
