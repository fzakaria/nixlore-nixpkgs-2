From: "Teo Camarasu" <teo.camarasu@tracsis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.ekg-core: fix build by relaxing bounds
Date: Wed, 02 Mar 2022 10:13:32 +0000
Message-ID: <162474.patch.e9eaf5ee7af8@nixpkgs.nixlore.dev>
In-Reply-To: <162474@nixpkgs.nixlore.dev>
References: <162474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162474/commits/e9eaf5ee7af8067afdf27cf92e298daa19bf786a
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 46015ecbbb47..b81f6aaaf196 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2333,4 +2333,7 @@ self: super: {
   # Too strict bounds on chell: https://github.com/fpco/haskell-filesystem/issues/24
   system-fileio = doJailbreak super.system-fileio;
 
+  # Bounds too strict on base and ghc-prim: https://github.com/tibbe/ekg-core/pull/43 (merged); waiting on hackage release
+  ekg-core  = doJailbreak super.ekg-core;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
