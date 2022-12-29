From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] stdenv: use `intersectAttrs` instead of `intersectLists`
Date: Thu, 29 Dec 2022 18:12:16 +0000
Message-ID: <208259.patch.0b067316d408@nixpkgs.nixlore.dev>
In-Reply-To: <208259@nixpkgs.nixlore.dev>
References: <208259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208259/commits/0b067316d40845426bc6f6dd44aa74c0b7f66028
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better complexity.
---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index db6d7e83f595..34bd70ad2624 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -483,7 +483,7 @@ else let
 
   checkedEnv =
     let
-      overlappingNames = lib.intersectLists (lib.attrNames env) (lib.attrNames derivationArg);
+      overlappingNames = lib.attrNames (builtins.intersectAttrs env derivationArg);
     in
     assert lib.assertMsg envIsExportable
       "When using structured attributes, `env` must be an attribute set of environment variables.";
