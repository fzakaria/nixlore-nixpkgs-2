From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.digits: unbreak
Date: Mon, 28 Feb 2022 21:49:43 +0000
Message-ID: <162269.patch.d9ef2dfa0274@nixpkgs.nixlore.dev>
In-Reply-To: <162269@nixpkgs.nixlore.dev>
References: <162269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162269/commits/d9ef2dfa0274caaf0cb30f247db33c561d81660e
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #162266
---
 .../development/haskell-modules/configuration-common.nix | 5 +++++
 .../configuration-hackage2nix/broken.yaml                | 1 -
 .../haskell-modules/patches/digits-fix-162266.patch      | 9 +++++++++
 3 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/haskell-modules/patches/digits-fix-162266.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9b31f4a074f6..7002e5e9bfb9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2318,4 +2318,9 @@ self: super: {
   # Too strict bounds on chell: https://github.com/fpco/haskell-filesystem/issues/24
   system-fileio = doJailbreak super.system-fileio;
 
+  # 2022-02-28: Unmaintained. Distribution.Simple must have changed since 2016
+  digits = appendPatches [
+    ./patches/digits-fix-162266.patch
+  ] super.digits;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 08c7b55c3fae..db9ad05a7d3e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1085,7 +1085,6 @@ broken-packages:
   - digest-pure
   - DigitalOcean
   - digitalocean-kzs
-  - digits
   - dijkstra-simple
   - DimensionalHash
   - dimensional-tf
diff --git a/pkgs/development/haskell-modules/patches/digits-fix-162266.patch b/pkgs/development/haskell-modules/patches/digits-fix-162266.patch
new file mode 100644
index 000000000000..f99b6543742d
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/digits-fix-162266.patch
@@ -0,0 +1,9 @@
+--- Setup.lhs.bak	2022-02-28 16:11:11.021132817 -0500
++++ digits-0.3.1/Setup.lhs	2022-02-28 16:31:19.631822707 -0500
+@@ -3,5 +3,5 @@
+ > import Distribution.Simple
+ > import System.Cmd
+ > tests _ _ _ _ = system "runhaskell src/Tests.hs" >> return ()
+-> main = defaultMainWithHooks (simpleUserHooks {runTests = tests})
++> main = defaultMainWithHooks (simpleUserHooks)
+ 
