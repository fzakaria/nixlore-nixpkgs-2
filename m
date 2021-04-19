From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Mon, 19 Apr 2021 19:58:23 +0000
Message-ID: <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
In-Reply-To: <119892@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892/commits/59740b02a7a61c49c2e1a65c927148b8480b4aaf
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deezer-python/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
index 7d7c54658a3f..cff9a666691d 100644
--- a/pkgs/development/python-modules/deezer-python/default.nix
+++ b/pkgs/development/python-modules/deezer-python/default.nix
@@ -13,6 +13,8 @@
 buildPythonPackage rec {
   pname = "deezer-python";
   version = "2.2.2";
+  disabled = pythonOlder "3.6";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "browniebroke";
@@ -21,10 +23,6 @@ buildPythonPackage rec {
     sha256 = "1l8l4lxlqsj921gk1mxcilp11jx31addiyd9pk604aldgqma709y";
   };
 
-  disabled = pythonOlder "3.6";
-
-  format = "pyproject";
-
   nativeBuildInputs = [
     poetry-core
   ];
