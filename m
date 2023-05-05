From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] pythonPackages.pynacl: fix cross
Date: Fri, 05 May 2023 19:10:31 +0000
Message-ID: <230171.patch.5c34adf2fb3b@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/5c34adf2fb3bceb9e764ef552da409363da29ac8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynacl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index bd92adf25011..f21cb041fe9e 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -8,6 +8,7 @@
 , libsodium
 , cffi
 , hypothesis
+, buildPackages
 }:
 
 buildPythonPackage rec {
@@ -25,7 +26,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    sphinxHook
+    buildPackages.python3Packages.sphinxHook
   ];
 
   buildInputs = [
