From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cbqn: hide bootstrap phases from nix-env, allow cross compilation
Date: Sat, 02 Oct 2021 11:58:12 +0000
Message-ID: <140268.patch.be37a5543808@nixpkgs.nixlore.dev>
In-Reply-To: <140268@nixpkgs.nixlore.dev>
References: <140268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140268/commits/be37a55438084eb5fd4a25dfb03bbc21a7bd23db
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Putting the phases into an attribute set will prevent nix-env from
  getting confused by multiple cbqn derivations with an identical
  name.

* Since the bytecode is platform-independent, we can easily
  cross-compile CBQN as long as we make sure to take a bootstrap
  executable we can actually run.
---
 pkgs/top-level/all-packages.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c50474e3dadc..19babda6ae4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12827,17 +12827,20 @@ with pkgs;
 
   babashka = callPackage ../development/interpreters/clojure/babashka.nix { };
 
-  # BQN interpreters and compilers
-  cbqn = cbqn-phase2;
-  # And the classic bootstrapping process
-  cbqn-phase0 = callPackage ../development/interpreters/bqn/cbqn {
-    bqn-path = null;
-  };
-  cbqn-phase1 = callPackage ../development/interpreters/bqn/cbqn {
-    bqn-path = "${cbqn-phase0}/bin/bqn";
-  };
-  cbqn-phase2 = callPackage ../development/interpreters/bqn/cbqn {
-    bqn-path = "${cbqn-phase1}/bin/bqn";
+  cbqn = cbqnBootstrap.phase2;
+
+  cbqnBootstrap = lib.dontRecurseIntoAttrs {
+    phase0 = callPackage ../development/interpreters/bqn/cbqn {
+      bqn-path = null;
+    };
+
+    phase1 = callPackage ../development/interpreters/bqn/cbqn {
+      bqn-path = "${buildPackages.cbqnBootstrap.phase0}/bin/bqn";
+    };
+
+    phase2 = callPackage ../development/interpreters/bqn/cbqn {
+      bqn-path = "${buildPackages.cbqnBootstrap.phase1}/bin/bqn";
+    };
   };
 
   chibi = callPackage ../development/interpreters/chibi { };
