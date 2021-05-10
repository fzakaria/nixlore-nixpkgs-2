From: "Tom Sydney Kerckhove" <syd@cs-syd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: unbreak bson and mongoDB
Date: Mon, 10 May 2021 08:27:20 +0000
Message-ID: <122428.patch.c37e1af875c9@nixpkgs.nixlore.dev>
In-Reply-To: <122428@nixpkgs.nixlore.dev>
References: <122428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122428/commits/c37e1af875c9169ac7b53f71fcbb593701793a0a
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7cad4d339f46..cd2936771d48 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1898,4 +1898,19 @@ EOT
     })
   ];
 
+  bson = overrideCabal super.bson (drv: {
+    # We replace 'network' by 'network-bsd' because cabal2nix cannot correctly that pick up.
+    libraryHaskellDepends = with pkgs.haskellPackages; [
+      base
+      binary
+      bytestring
+      cryptohash-md5
+      data-binary-ieee754
+      mtl
+      network-bsd # network-bsd AND NOT network
+      text
+      time
+    ];
+  });
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
