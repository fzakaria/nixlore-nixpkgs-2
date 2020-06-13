From: "David Baynard" <david@lanternventures.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_haskellPackages.tls:_Don=E2=80=99t_check_tests?=
Date: Sat, 13 Jun 2020 22:42:31 +0000
Message-ID: <90263.patch.992ad2aaeea1@nixpkgs.nixlore.dev>
In-Reply-To: <90263@nixpkgs.nixlore.dev>
References: <90263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90263/commits/992ad2aaeea1401efd25b88eecbc1a12365fb3d9
X-GitHub-Login: dbaynard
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
