From: "David Baynard" <david@lanternventures.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_20/36]_haskellPackages.x509-validation:_Don=E2=80=99t_ch?= =?utf-8?q?eck_tests?=
Date: Wed, 10 Jun 2020 08:56:08 +0000
Message-ID: <90032.patch.6dcb4185f605@nixpkgs.nixlore.dev>
In-Reply-To: <90032@nixpkgs.nixlore.dev>
References: <90032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90032/commits/6dcb4185f605ad0c5c54e04a554974e9c88c474b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite hangs — issue vincenthz/hs-certificate#120.

Required to build tls, and thereby stack.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 84f33911f31e..4b5df5082c83 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1484,4 +1484,7 @@ self: super: {
     dhall = self.dhall_1_30_0;
   };
 
+  # Stack
+  x509-validation = dontCheck super.x509-validation;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
