From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] haxePackages: Allow passing src instead of sha256
Date: Thu, 18 Mar 2021 23:44:52 +0000
Message-ID: <116800.patch.c8bbaf3cb45d@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/c8bbaf3cb45d90d15c303b383ac0530563cea442
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For when the source should be fetched from somewhere other than the
Haxe Library (e.g. GitHub).
---
 pkgs/top-level/haxe-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 66faa6f7cdbc..156477d1d526 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -23,20 +23,22 @@ let
     buildHaxeLib = {
       libname,
       version,
-      sha256,
+      sha256 ? null,
+      src ? null,
       meta,
       ...
     } @ attrs:
+      assert sha256 != null || src != null;
       stdenv.mkDerivation (attrs // {
         name = "${libname}-${version}";
 
         buildInputs = (attrs.buildInputs or []) ++ [ haxe neko ]; # for setup-hook.sh to work
-        src = fetchzip rec {
+        src = attrs.src or (fetchzip rec {
           name = "${libname}-${version}";
           url = "http://lib.haxe.org/files/3.0/${withCommas name}.zip";
           inherit sha256;
           stripRoot = false;
-        };
+        });
 
         installPhase = attrs.installPhase or ''
           runHook preInstall
