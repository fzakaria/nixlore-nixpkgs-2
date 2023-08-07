From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages.gi-javascriptcore: respect argv limit for GHC >= 9.4
Date: Mon, 07 Aug 2023 15:32:25 +0000
Message-ID: <247760.patch.d331730b4669@nixpkgs.nixlore.dev>
In-Reply-To: <247760@nixpkgs.nixlore.dev>
References: <247760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247760/commits/d331730b4669213bb85749abdc1514dfd91aaa1c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 0379794a85e8..ec4fd44237f7 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1312,4 +1312,9 @@ self: super: builtins.intersectAttrs super {
   # Sydtest has a brittle test suite that will only work with the exact
   # versions that it ships with.
   sydtest = dontCheck super.sydtest;
+
+  # Prevent argv limit being exceeded when invoking $CC.
+  gi-javascriptcore = overrideCabal {
+    __onlyPropagateKnownPkgConfigModules = true;
+  } super.gi-javascriptcore;
 }
