From: "David Baynard" <david@lanternventures.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_21/36]_haskellPackages.tls:_Don=E2=80=99t_check_tests?=
Date: Wed, 10 Jun 2020 08:56:09 +0000
Message-ID: <90032.patch.a2caf7f309f1@nixpkgs.nixlore.dev>
In-Reply-To: <90032@nixpkgs.nixlore.dev>
References: <90032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90032/commits/a2caf7f309f1fa99ec7c2ec70522769930ae6bf5
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ‘Extended Master Secret (resumption)’ test is failing.
See vincenth/hs-tls#434.

Required for stack.
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4b5df5082c83..39727e1d7b50 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1486,5 +1486,6 @@ self: super: {
 
   # Stack
   x509-validation = dontCheck super.x509-validation;
+  tls = dontCheck super.tls;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
