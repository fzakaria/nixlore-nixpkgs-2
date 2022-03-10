From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] haxePackages: Allow passing src instead of sha256
Date: Thu, 10 Mar 2022 17:34:07 +0000
Message-ID: <163583.patch.ed776a4518cc@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/ed776a4518ccecc449107477a77a50a325cfb1d9
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For when the source should be fetched from somewhere other than the
Haxe Library (e.g. GitHub).
---
 pkgs/top-level/haxe-packages.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index e3221412aaa1..a7029a571683 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -17,23 +17,25 @@ let
     cp -dpR ${files} "$out/lib/haxe/${withCommas libname}/${withCommas version}/"
   '';
 
-  buildHaxeLib =
-    { libname
-    , version
-    , sha256
-    , meta
-    , ...
-    } @ attrs:
+  buildHaxeLib = {
+    libname,
+    version,
+    sha256 ? null,
+    src ? null,
+    meta,
+    ...
+  } @ attrs:
+    assert sha256 != null || src != null;
     stdenv.mkDerivation (attrs // {
       name = "${libname}-${version}";
 
       buildInputs = (attrs.buildInputs or [ ]) ++ [ haxe neko ]; # for setup-hook.sh to work
-      src = fetchzip rec {
+      src = attrs.src or (fetchzip rec {
         name = "${libname}-${version}";
         url = "http://lib.haxe.org/files/3.0/${withCommas name}.zip";
         inherit sha256;
         stripRoot = false;
-      };
+      });
 
       installPhase = attrs.installPhase or ''
         runHook preInstall
