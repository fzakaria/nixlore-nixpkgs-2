From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.haskell.ghcjs-eval: check that ghcjs package set evaluates
Date: Thu, 31 Mar 2022 11:11:08 +0000
Message-ID: <166552.patch.96c6fc473008@nixpkgs.nixlore.dev>
In-Reply-To: <166552@nixpkgs.nixlore.dev>
References: <166552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166552/commits/96c6fc473008c1f90ea0c16281c587f087340329
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/haskell/default.nix            | 1 +
 pkgs/test/haskell/ghcjs-eval/default.nix | 6 ++++++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/test/haskell/ghcjs-eval/default.nix

diff --git a/pkgs/test/haskell/default.nix b/pkgs/test/haskell/default.nix
index 03e4f3461558..639d88584d5b 100644
--- a/pkgs/test/haskell/default.nix
+++ b/pkgs/test/haskell/default.nix
@@ -3,6 +3,7 @@
 lib.recurseIntoAttrs {
   shellFor = callPackage ./shellFor { };
   documentationTarball = callPackage ./documentationTarball { };
+  ghcjs-eval = callPackage ./ghcjs-eval { };
   setBuildTarget = callPackage ./setBuildTarget { };
   writers = callPackage ./writers { };
 }
diff --git a/pkgs/test/haskell/ghcjs-eval/default.nix b/pkgs/test/haskell/ghcjs-eval/default.nix
new file mode 100644
index 000000000000..2a1592103232
--- /dev/null
+++ b/pkgs/test/haskell/ghcjs-eval/default.nix
@@ -0,0 +1,6 @@
+# This tests that we at least are able to evaluate a ghcjs-based derivation
+# to avoid accidental evaluation-related regressions. We can't test actually
+# building ghcjs, as it exceeds the output limit on Hydra.
+{ haskell, emptyFile }:
+
+builtins.seq haskell.packages.ghcjs.hello.drvPath emptyFile
