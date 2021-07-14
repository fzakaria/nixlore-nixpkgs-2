From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hackage-db: 2.1.1 -> 2.1.2
Date: Wed, 14 Jul 2021 19:33:36 +0000
Message-ID: <130214.patch.02eecba70f9c@nixpkgs.nixlore.dev>
In-Reply-To: <130214@nixpkgs.nixlore.dev>
References: <130214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130214/commits/02eecba70f9c91adceff991d6b2eb1d6436f9ed6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d62741d590ee..08f6a832a401 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1963,4 +1963,12 @@ EOT
   # https://github.com/kcsongor/generic-lens/issues/133
   generic-optics = dontCheck super.generic-optics;
 
+  # Upgrade hackage-db as a fix for this issue:
+  # https://github.com/NixOS/cabal2nix/issues/501
+  hackage-db = overrideCabal super.hackage-db {
+    version = "2.1.2";
+    sha256 = "1aj82n2ay16zman829gq7s9dkg3qyyavca8hhjfibx8hzg6pmnap";
+    editedCabalFile = null;
+  };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
