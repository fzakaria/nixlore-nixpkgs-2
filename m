From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38: fix find_library patch logic
Date: Wed, 06 Jan 2021 18:02:05 +0000
Message-ID: <108601.patch.5fea376cf04e@nixpkgs.nixlore.dev>
In-Reply-To: <108601@nixpkgs.nixlore.dev>
References: <108601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108601/commits/5fea376cf04e84cc37ba69a1c340de9177fb7f44
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index a26c209acc9a..19c610b60afb 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -216,8 +216,8 @@ in with passthru; stdenv.mkDerivation {
       else
         ./3.7/fix-finding-headers-when-cross-compiling.patch
     )
-  ] ++ optionals (isPy37) [
-    # Backport a fix for ctypes.util.find_library.
+  ] ++ optionals (isPy37 || (isPy38 && pythonOlder "3.8.7")) [
+    # Backport a fix for ctypes.util.find_library. This patch was applied to python3.8 in 3.8.7
     ./3.7/find_library.patch
   ];
 
