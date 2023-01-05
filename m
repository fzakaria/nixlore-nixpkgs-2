From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackages.fusepy: fix fuse path
Date: Thu, 05 Jan 2023 03:05:55 +0000
Message-ID: <209128.patch.84acfec68b9a@nixpkgs.nixlore.dev>
In-Reply-To: <209128@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128/commits/84acfec68b9a41e0dcc6989dafacc7827cd5e781
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fusepy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
index 6e33666d6951..01c858c72906 100644
--- a/pkgs/development/python-modules/fusepy/default.nix
+++ b/pkgs/development/python-modules/fusepy/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   # be able to find libfuse in /usr/local/lib.
   patchPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     substituteInPlace fuse.py --replace \
-      "find_library('fuse')" "'${pkgs.fuse}/lib/libfuse.so'"
+      "find_library('fuse')" "'${lib.getLib pkgs.fuse}/lib/libfuse.so'"
   '';
 
   meta = with lib; {
