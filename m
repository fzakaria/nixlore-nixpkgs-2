From: "Felix Maurer" <felix@felix-maurer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stgit: use regular libiconv
Date: Fri, 28 Jul 2023 11:52:01 +0000
Message-ID: <245862.patch.0204775a5fc9@nixpkgs.nixlore.dev>
In-Reply-To: <245862@nixpkgs.nixlore.dev>
References: <245862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245862/commits/0204775a5fc99872c5cd10ad746f0ed1aded4124
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin specific libiconv is not needed.
---
 pkgs/applications/version-management/stgit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/stgit/default.nix b/pkgs/applications/version-management/stgit/default.nix
index 3012bf47057e..92f6e70090ce 100644
--- a/pkgs/applications/version-management/stgit/default.nix
+++ b/pkgs/applications/version-management/stgit/default.nix
@@ -13,6 +13,7 @@
 , git
 , perl
 , darwin
+, libiconv
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -36,7 +37,7 @@ rustPlatform.buildRustPackage rec {
   nativeCheckInputs = [
     git perl
   ] ++ lib.optionals stdenv.isDarwin [
-    darwin.system_cmds darwin.libiconv
+    darwin.system_cmds libiconv
   ];
 
   patches = [
