From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: transitive-unsupported-packages.nix
Date: Wed, 26 Apr 2023 18:40:28 +0000
Message-ID: <228368.patch.5e4deccace4c@nixpkgs.nixlore.dev>
In-Reply-To: <228368@nixpkgs.nixlore.dev>
References: <228368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228368/commits/5e4deccace4caea4a3ad826d6254c0481025f9ef
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../transitive-unsupported-packages.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 maintainers/scripts/haskell/transitive-unsupported-packages.nix

diff --git a/maintainers/scripts/haskell/transitive-unsupported-packages.nix b/maintainers/scripts/haskell/transitive-unsupported-packages.nix
new file mode 100644
index 000000000000..32d93aa9a740
--- /dev/null
+++ b/maintainers/scripts/haskell/transitive-unsupported-packages.nix
@@ -0,0 +1,25 @@
+let
+  nixpkgs = import ../../..;
+  inherit (nixpkgs { system = "x86_64-linux"; }) pkgs lib;
+  getEvaluating = x:
+    builtins.attrNames (
+      lib.filterAttrs (
+        _: v: (builtins.tryEval (v.outPath or null)).success && lib.isDerivation v && !v.meta.broken
+      ) x
+    );
+  evaluatingOn-default = getEvaluating pkgs.haskellPackages;
+  evaluatingOn-aarch64-darwin = getEvaluating (nixpkgs { system = "aarch64-darwin"; }).haskellPackages;
+  evaluatingOn-x86_64-darwin = getEvaluating (nixpkgs { system = "x86_64-darwin"; }).haskellPackages;
+  evaluatingOn-aarch64-linux = getEvaluating (nixpkgs { system = "aarch64-linux"; }).haskellPackages;
+  unsupported-aarch64 = lib.subtractLists (evaluatingOn-aarch64-darwin ++ evaluatingOn-aarch64-linux) evaluatingOn-x86_64-darwin;
+  unsupported-darwin = lib.subtractLists (evaluatingOn-aarch64-darwin ++ evaluatingOn-x86_64-darwin) evaluatingOn-aarch64-linux;
+  only-default = lib.subtractLists (evaluatingOn-aarch64-darwin ++ evaluatingOn-x86_64-darwin ++ evaluatingOn-aarch64-linux) evaluatingOn-default;
+in
+''
+  noarm:
+  ${lib.concatMapStringsSep "\n" (x: " - ${x}") unsupported-aarch64}
+  nodarwin:
+  ${lib.concatMapStringsSep "\n" (x: " - ${x}") unsupported-darwin}
+  noeverything:
+  ${lib.concatMapStringsSep "\n" (x: " - ${x}") only-default}
+''
