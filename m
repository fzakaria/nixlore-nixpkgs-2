From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: Fix cross compilation of derivations defined in NixOS via pkgs
Date: Thu, 08 Sep 2022 16:35:58 +0000
Message-ID: <190358.patch.f7077ba1311a@nixpkgs.nixlore.dev>
In-Reply-To: <190358@nixpkgs.nixlore.dev>
References: <190358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190358/commits/f7077ba1311a49c91493a6696f4ec0dd568f297a
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/nixpkgs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 80b8ef591d3a..e8becb6bf8cc 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -337,7 +337,7 @@ in
 
   config = {
     _module.args = {
-      pkgs = finalPkgs;
+      pkgs = finalPkgs.__splicedPackages;
     };
 
     assertions = [
