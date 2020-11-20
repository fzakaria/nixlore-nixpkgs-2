From: "Eduardo V" <lalohao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.binary-search: unbreak and patch
Date: Fri, 20 Nov 2020 22:44:50 +0000
Message-ID: <104426.patch.810bc3c38e4d@nixpkgs.nixlore.dev>
In-Reply-To: <104426@nixpkgs.nixlore.dev>
References: <104426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104426/commits/810bc3c38e4d4f06ecbf5f2773331ce22d5d8be3
X-GitHub-Login: LaloHao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 .../haskell-modules/configuration-hackage2nix.yaml        | 1 -
 .../patches/binary-search-fix-for-ghc-8.patch             | 8 ++++++++
 3 files changed, 9 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/binary-search-fix-for-ghc-8.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index afe26660d084..8ca0a6380159 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -261,7 +261,7 @@ self: super: {
         });
   aws-kinesis = dontCheck super.aws-kinesis;            # needs aws credentials for testing
   binary-protocol = dontCheck super.binary-protocol;    # http://hydra.cryp.to/build/499749/log/raw
-  binary-search = dontCheck super.binary-search;
+  binary-search = dontCheck (appendPatch super.binary-search ./patches/binary-search-fix-for-ghc-8.patch);
   bits = dontCheck super.bits;                          # http://hydra.cryp.to/build/500239/log/raw
   bloodhound = dontCheck super.bloodhound;
   buildwrapper = dontCheck super.buildwrapper;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index ca1e6b198b8b..bc34e0b6b0af 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3409,7 +3409,6 @@ broken-packages:
   - binary-indexed-tree
   - binary-protocol
   - binary-protocol-zmq
-  - binary-search
   - binary-streams
   - binary-tagged
   - binary-typed
diff --git a/pkgs/development/haskell-modules/patches/binary-search-fix-for-ghc-8.patch b/pkgs/development/haskell-modules/patches/binary-search-fix-for-ghc-8.patch
new file mode 100644
index 000000000000..c2029ab22fbd
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/binary-search-fix-for-ghc-8.patch
@@ -0,0 +1,8 @@
+diff --git a/Setup.hs b/Setup.hs
+index 362b40c..9a994af 100644
+--- a/Setup.hs
++++ b/Setup.hs
+@@ -1,2 +1,2 @@
+ import Distribution.Simple
+-main = defaultMainWithHooks defaultUserHooks
++main = defaultMain
