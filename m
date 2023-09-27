From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.pytest-black: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:48 +0000
Message-ID: <257527.patch.f8fac9c0d4a7@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/f8fac9c0d4a726e4c5bb62a826bb760436d4cf8b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-black/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-black/default.nix b/pkgs/development/python-modules/pytest-black/default.nix
index 918d53c4fa7f..1dd9faa3e93f 100644
--- a/pkgs/development/python-modules/pytest-black/default.nix
+++ b/pkgs/development/python-modules/pytest-black/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   # does not contain tests
   doCheck = false;
-  pythonImportsCheck = [ "pytest_black" ];
+  pythonImportsExtrasCheck = [ "pytest_black" ];
 
   meta = with lib; {
     description = "A pytest plugin to enable format checking with black";
