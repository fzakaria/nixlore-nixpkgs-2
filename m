From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintaintainers/scripts/haskell: Add r-deps information to build-report
Date: Thu, 09 Sep 2021 22:58:28 +0000
Message-ID: <137235.patch.a3ec7fbdcb5d@nixpkgs.nixlore.dev>
In-Reply-To: <137235@nixpkgs.nixlore.dev>
References: <137235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137235/commits/a3ec7fbdcb5dcb8646bc25e32f1a44b89689a662
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/haskell/r-deps.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 maintainers/scripts/haskell/r-deps.nix

diff --git a/maintainers/scripts/haskell/r-deps.nix b/maintainers/scripts/haskell/r-deps.nix
new file mode 100644
index 000000000000..b77a2f5d47a7
--- /dev/null
+++ b/maintainers/scripts/haskell/r-deps.nix
@@ -0,0 +1,11 @@
+let
+  pkgs = import ../../.. {};
+  inherit (pkgs) lib;
+  merge = attrs: nextName: attrs // { "${nextName}" = (attrs.${nextName} or 0) + 1; };
+  getDeps = _: pkg: builtins.filter (x: !isNull x) (map (x: x.pname or null) (pkg.propagatedBuildInputs or []));
+  isBroken = _: pkg: pkg.meta.broken or false;
+in
+  {
+    all = builtins.foldl' merge {} (lib.flatten (lib.mapAttrsToList getDeps pkgs.haskellPackages));
+    broken = builtins.foldl' merge {} (lib.flatten (lib.mapAttrsToList getDeps (lib.filterAttrs isBroken pkgs.haskellPackages)));
+  }
