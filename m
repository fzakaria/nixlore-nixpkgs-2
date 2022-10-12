From: "Evangelos Paterakis" <evan@geopjr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] fix: mark broken if > 1.3.x and 1686-linux
Date: Wed, 12 Oct 2022 01:08:51 +0000
Message-ID: <195606.patch.ffa22c68ea21@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606/commits/ffa22c68ea210b041efe56d7a0bffc194711fe64
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or > 1.5.x and aarch64-linux
---
 pkgs/development/compilers/crystal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index d761431326fe..67b9296b5d68 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -67,7 +67,7 @@ let
         patchShebangs $out/bin/crystal
       '';
 
-      meta.broken = lib.versionOlder version "1.2.0" && isAarch64Darwin;
+      meta.broken = (lib.versionOlder version "1.2.0" && isAarch64Darwin) || (lib.versionAtLeast version "1.3.0" && stdenv.system == "i686-linux") || (lib.versionAtLeast version "1.5.0" && stdenv.system == "aarch64-linux");
     };
 
   commonBuildInputs = extraBuildInputs: [
