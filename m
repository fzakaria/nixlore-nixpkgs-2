From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] add libstdc++.so to the rpath
Date: Sun, 21 Aug 2022 18:42:39 +0000
Message-ID: <187779.patch.6973fee677fb@nixpkgs.nixlore.dev>
In-Reply-To: <187779@nixpkgs.nixlore.dev>
References: <187779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187779/commits/6973fee677fba95336336b528d87304ca7b98b3d
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchdata/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchdata/bin.nix b/pkgs/development/python-modules/torchdata/bin.nix
index 1f1746a079f1..0b9d2b37a44e 100644
--- a/pkgs/development/python-modules/torchdata/bin.nix
+++ b/pkgs/development/python-modules/torchdata/bin.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   ];
 
   postFixup = let
-    rpath = lib.makeLibraryPath [ zlib ];
+    rpath = lib.makeLibraryPath [ stdenv.cc.cc.lib zlib ];
   in ''
     find $out/${python.sitePackages}/torchdata -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
       echo "setting rpath for $lib..."
