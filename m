From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neorg-haskell-parser: init at unstable-2023-03-17
Date: Thu, 16 Mar 2023 12:46:45 +0000
Message-ID: <221486.patch.9625ba4113da@nixpkgs.nixlore.dev>
In-Reply-To: <221486@nixpkgs.nixlore.dev>
References: <221486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221486/commits/9625ba4113da1b7d1c8bd8075116898a5f51c049
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/neorg-haskell-parser/default.nix     | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/tools/misc/neorg-haskell-parser/default.nix

diff --git a/pkgs/tools/misc/neorg-haskell-parser/default.nix b/pkgs/tools/misc/neorg-haskell-parser/default.nix
new file mode 100644
index 000000000000..b3a2b5f05ccd
--- /dev/null
+++ b/pkgs/tools/misc/neorg-haskell-parser/default.nix
@@ -0,0 +1,67 @@
+{ mkDerivation
+, fetchFromGitHub
+, aeson
+, base
+, bytestring
+, containers
+, hspec
+, HUnit
+, lib
+, megaparsec
+, optparse-applicative
+, pandoc-types
+, parser-combinators
+, text
+, these
+, transformers
+, vector
+}:
+
+mkDerivation rec {
+  pname = "neorg-haskell-parser";
+  version = "unstable-2023-03-17";
+
+  src = fetchFromGitHub {
+    owner = "Simre1";
+    repo = pname;
+    rev = "685cd09f5ac7ff06dac4609a30eca3db693cf548";
+    hash = "sha256-8EmRGUWyaP9cBGwlNBO5vJXBCCNK6691tPX7gbTulNo=";
+  };
+
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    base
+    bytestring
+    containers
+    megaparsec
+    parser-combinators
+    text
+    these
+    transformers
+    vector
+  ];
+  executableHaskellDepends = [
+    aeson
+    base
+    bytestring
+    containers
+    optparse-applicative
+    pandoc-types
+    text
+    transformers
+  ];
+  testHaskellDepends = [
+    base
+    hspec
+    HUnit
+    text
+    these
+  ];
+  mainProgram = "neorg-pandoc";
+
+  description = "Neorg Haskell Parser aims to be a complete implementation of the Neorg markup specification";
+  homepage = "https://github.com/Simre1/neorg-haskell-parser";
+  license = lib.licenses.mit;
+  maintainers = with maintainers; [ GaetanLepage ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1708180d2d8b..32ca183d00bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10133,6 +10133,10 @@ with pkgs;
 
   neofetch = callPackage ../tools/misc/neofetch { };
 
+  neorg-haskell-parser = with haskell.lib.compose; lib.pipe
+    (haskellPackages.callPackage ../tools/misc/neorg-haskell-parser { })
+    [ justStaticExecutables doJailbreak ];
+
   nerdfonts = callPackage ../data/fonts/nerdfonts { };
 
   netatalk = callPackage ../tools/filesystems/netatalk { };
