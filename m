From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pcsc-safenet: add comments documenting library symlink munging
Date: Fri, 03 Mar 2023 18:49:45 +0000
Message-ID: <219388.patch.8b5a5c29f7ed@nixpkgs.nixlore.dev>
In-Reply-To: <219388@nixpkgs.nixlore.dev>
References: <219388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219388/commits/8b5a5c29f7ed0ab739b8581518ba9aabd2b74ffd
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsc-safenet/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
index c424dfb32667..2fcbd302e8cc 100644
--- a/pkgs/tools/security/pcsc-safenet/default.nix
+++ b/pkgs/tools/security/pcsc-safenet/default.nix
@@ -57,15 +57,17 @@ stdenv.mkDerivation rec {
     mkdir "$out"
     cp -r ./* "$out/"
 
+    # for each library like libfoo.so.1.2.3, create symlinks to it from libfoo.so, libfoo.so.1, libfoo.so.1.2
     (
       cd "$out/lib/" || exit
-      for f in *.so.*.*.*; do
-        ln -sf "$f" "''${f%.*}" || exit
-        ln -sf "$f" "''${f%.*.*}" || exit
-        ln -sf "$f" "''${f%.*.*.*}" || exit
+      for f in *.so.*.*.*; do                # find library names with three-layer suffixes
+        ln -sf "$f" "''${f%.*}" || exit      # strip only one suffix layer
+        ln -sf "$f" "''${f%.*.*}" || exit    # strip two suffix layers
+        ln -sf "$f" "''${f%.*.*.*}" || exit  # strip all three suffix layers
       done
     ) || exit
 
+    # when library links are missing in pcsc/drivers, create them
     (
       cd "$out/pcsc/drivers" || exit
       for f in *; do
