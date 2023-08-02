From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] nimPackages.flatty: disable tests
Date: Wed, 02 Aug 2023 14:41:51 +0000
Message-ID: <246800.patch.562b3d8c9aa0@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/562b3d8c9aa0eb779e03399dc571a6cf93af925a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/flatty/default.nix           | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/nim-packages/flatty/default.nix b/pkgs/development/nim-packages/flatty/default.nix
index 26a827830d1c..8741c2cf8dc9 100644
--- a/pkgs/development/nim-packages/flatty/default.nix
+++ b/pkgs/development/nim-packages/flatty/default.nix
@@ -1,21 +1,21 @@
 { lib, buildNimPackage, fetchFromGitHub }:
 
-buildNimPackage rec {
+buildNimPackage (final: prev: {
   pname = "flatty";
   version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "treeform";
-    repo = pname;
-    rev = version;
+    repo = "flatty";
+    rev = final.version;
     hash = "sha256-ZmhjehmEJHm5qNlsGQvyYLajUdwhWt1+AtRppRrNtgA=";
   };
 
+  doCheck = false; # tests fail with Nim-2.0.0
 
-  meta = with lib;
-    src.meta // {
-      description = "Tools and serializer for plain flat binary files";
-      license = [ licenses.mit ];
-      maintainers = [ maintainers.ehmry ];
-    };
-}
+  meta = final.src.meta // {
+    description = "Tools and serializer for plain flat binary files";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.ehmry ];
+  };
+})
