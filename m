From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! pythonPackages: add format = "build" for pypa/build
Date: Fri, 05 May 2023 15:08:33 +0000
Message-ID: <230131.patch.0f3bc1c0666e@nixpkgs.nixlore.dev>
In-Reply-To: <230131@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131/commits/0f3bc1c0666eca67a6f5dba4c849b1c1cf67bb49
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 6490e784961b..c601729a8237 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -105,7 +105,7 @@
 let
   inherit (python) stdenv;
 
-  withDistOutput = lib.elem format ["pyproject" "setuptools" "build" "flit" "wheel"];
+  withDistOutput = lib.elem format ["pyproject" "setuptools" "flit" "wheel"];
 
   name_ = name;
 
@@ -183,8 +183,6 @@ let
       unzip
     ] ++ lib.optionals (format == "setuptools") [
       setuptoolsBuildHook
-    ] ++ lib.optionals (format == "build") [
-      pypaBuildHook
     ] ++ lib.optionals (format == "flit") [
       flitBuildHook
     ] ++ lib.optionals (format == "pyproject") [
