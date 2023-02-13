From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.purescript: jailbreak `build-tool-depends`
Date: Mon, 13 Feb 2023 10:27:13 +0000
Message-ID: <216144.patch.ad0d5b64c2ce@nixpkgs.nixlore.dev>
In-Reply-To: <216144@nixpkgs.nixlore.dev>
References: <216144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216144/commits/ad0d5b64c2ce8b96eff168c4e0df282813f416c9
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jailbreak-cabal` currently does not relax `build-tool-depends`
constraints, so add a patch.
---
 .../haskell-modules/configuration-common.nix  |  1 +
 ...escript-jailbreak-build-tool-depends.patch | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/purescript-jailbreak-build-tool-depends.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d3e5d12b1cf3..ae14cfe56781 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2223,6 +2223,7 @@ self: super: {
             # but it compiles cleanly using deps in LTS-18 as well.  This jailbreak can
             # likely be removed when purescript-0.14.6 is released.
             doJailbreak
+            (appendPatch ./patches/purescript-jailbreak-build-tool-depends.patch)
             # Generate shell completions
             (self.generateOptparseApplicativeCompletions [ "purs" ])
           ]);
diff --git a/pkgs/development/haskell-modules/patches/purescript-jailbreak-build-tool-depends.patch b/pkgs/development/haskell-modules/patches/purescript-jailbreak-build-tool-depends.patch
new file mode 100644
index 000000000000..1da2eb66534d
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/purescript-jailbreak-build-tool-depends.patch
@@ -0,0 +1,32 @@
+diff --git a/purescript.cabal b/purescript.cabal
+index ac78a66075f..96cefbb9abf 100644
+--- a/purescript.cabal
++++ b/purescript.cabal
+@@ -233,7 +233,7 @@ library
+         Language.PureScript.Types
+         System.IO.UTF8
+ 
+-    build-tool-depends: happy:happy ==1.20.0
++    build-tool-depends: happy:happy
+     hs-source-dirs:     src
+     other-modules:
+         Data.Text.PureScript
+@@ -322,7 +322,7 @@ library
+ 
+ executable purs
+     main-is:            Main.hs
+-    build-tool-depends: happy:happy ==1.20.0
++    build-tool-depends: happy:happy
+     hs-source-dirs:     app
+     other-modules:
+         Command.Bundle
+@@ -435,8 +435,7 @@ test-suite tests
+     type:               exitcode-stdio-1.0
+     main-is:            Main.hs
+     build-tool-depends:
+-        happy:happy ==1.20.0, hspec-discover:hspec-discover,
+-        purescript:purs
++        happy:happy, hspec-discover:hspec-discover, purescript:purs
+ 
+     hs-source-dirs:     tests
+     other-modules:
