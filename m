From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages.libBF: use packaged libbf
Date: Sat, 07 Aug 2021 13:05:38 +0000
Message-ID: <133016.patch.c064d2b7c7e2@nixpkgs.nixlore.dev>
In-Reply-To: <133016@nixpkgs.nixlore.dev>
References: <133016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133016/commits/c064d2b7c7e29c851a99fef51d46206e1258f790
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-nix.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 1c96024fc0d6..69d902255d5e 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -949,4 +949,15 @@ self: super: builtins.intersectAttrs super {
       })
     )
   );
+
+  # Use nix packaged libBF
+  libBF = overrideCabal super.libBF (drv: {
+    librarySystemDepends = [
+      pkgs.libbf
+    ] ++ (drv.librarySystemDepends or []);
+    configureFlags = [
+      "-fsystem-libbf"
+    ] ++ (drv.configureFlags or []);
+  });
+
 }
