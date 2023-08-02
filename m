From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] nimPackages.nimsimd: 1.0.0 -> 1.2.5
Date: Wed, 02 Aug 2023 14:41:49 +0000
Message-ID: <246800.patch.ee646c2e743f@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/ee646c2e743f63c2b7ed2921e39daa97cc93afba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/nimsimd/default.nix          | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/nim-packages/nimsimd/default.nix b/pkgs/development/nim-packages/nimsimd/default.nix
index 9ccd96453572..57f85054ae37 100644
--- a/pkgs/development/nim-packages/nimsimd/default.nix
+++ b/pkgs/development/nim-packages/nimsimd/default.nix
@@ -1,7 +1,18 @@
-{ fetchNimble }:
+{ lib, buildNimPackage, fetchFromGitHub }:
 
-fetchNimble {
+buildNimPackage (final: prev: {
   pname = "nimsimd";
-  version = "1.0.0";
-  hash = "sha256-kp61fylAJ6MSN9hLYLi7CU2lxVR/lbrNCvZTe0LJLGo=";
-}
+  version = "1.2.5";
+  src = fetchFromGitHub {
+    owner = "guzba";
+    repo = "nimsimd";
+    rev = final.version;
+    hash = "sha256-EYLzpzmNUwEOEndAwnUXCqpIUMmpinpiZq+P6zO0Kk8=";
+  };
+  meta = final.src.meta // {
+    description = "Pleasant Nim bindings for SIMD instruction sets";
+    homepage = "https://github.com/guzba/nimsimd";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+})
