From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pynacl: fix cross
Date: Sat, 05 Aug 2023 23:37:32 +0000
Message-ID: <247418.patch.35c1e355fdf4@nixpkgs.nixlore.dev>
In-Reply-To: <247418@nixpkgs.nixlore.dev>
References: <247418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247418/commits/35c1e355fdf4f46265b67a9f1f5ec3a5fb45e28a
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
