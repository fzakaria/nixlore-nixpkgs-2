From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arion: 0.1.2.0 -> 0.1.3.0
Date: Thu, 03 Jun 2021 20:55:40 +0000
Message-ID: <125563.patch.7dc8ee9b2059@nixpkgs.nixlore.dev>
In-Reply-To: <125563@nixpkgs.nixlore.dev>
References: <125563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125563/commits/7dc8ee9b20596c2fd8a4af04d82714610305275e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/arion/arion-compose.nix    | 27 +++++++++++++++++++
 .../haskell-modules/non-hackage-packages.nix  | 12 +++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/virtualization/arion/arion-compose.nix

diff --git a/pkgs/applications/virtualization/arion/arion-compose.nix b/pkgs/applications/virtualization/arion/arion-compose.nix
new file mode 100644
index 000000000000..d36425f9250e
--- /dev/null
+++ b/pkgs/applications/virtualization/arion/arion-compose.nix
@@ -0,0 +1,27 @@
+{ mkDerivation, aeson, aeson-pretty, async, base, bytestring
+, directory, hspec, lens, lens-aeson, lib, optparse-applicative
+, process, protolude, QuickCheck, temporary, text, unix
+}:
+mkDerivation {
+  pname = "arion-compose";
+  version = "0.1.3.0";
+  sha256 = "9e18448f8489303f0d9fee020ad1ceb896f4e71eedb537c0c0ef0f1f3ade80df";
+  isLibrary = true;
+  isExecutable = true;
+  enableSeparateDataOutput = true;
+  libraryHaskellDepends = [
+    aeson aeson-pretty async base bytestring directory lens lens-aeson
+    process protolude temporary text unix
+  ];
+  executableHaskellDepends = [
+    aeson aeson-pretty async base bytestring directory lens lens-aeson
+    optparse-applicative process protolude temporary text unix
+  ];
+  testHaskellDepends = [
+    aeson aeson-pretty async base bytestring directory hspec lens
+    lens-aeson process protolude QuickCheck temporary text unix
+  ];
+  homepage = "https://github.com/hercules-ci/arion#readme";
+  description = "Run docker-compose with help from Nix/NixOS";
+  license = lib.licenses.asl20;
+}
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index 1882d68f2343..1e657d89a17f 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -36,4 +36,16 @@ self: super: {
   # Unofficial fork until PRs are merged https://github.com/pcapriotti/optparse-applicative/pulls/roberth
   # cabal2nix --maintainer roberth https://github.com/hercules-ci/optparse-applicative.git > pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
   hercules-ci-optparse-applicative = self.callPackage ../misc/haskell/hercules-ci-optparse-applicative.nix {};
+
+  #
+  # Backports
+  #
+
+  # This file overrides packages in `hackage-packages.nix`.
+
+  # Backport arion, to support Podman instead of Docker, for those who need NixOS-based containers.
+  # Generated with:
+  # nix-shell -I nixpkgs=$PWD -p cabal-install -p cabal2nix --run 'cabal update; cabal2nix cabal://arion-compose > pkgs/applications/virtualization/arion/arion-compose.nix'
+  arion-compose = self.callPackage ../../applications/virtualization/arion/arion-compose.nix {};
+
 }
