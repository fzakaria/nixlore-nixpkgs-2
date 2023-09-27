From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.pybigwig: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:26 +0000
Message-ID: <257527.patch.322a4464de5f@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/322a4464de5f73565f398d7435c11c1e25eb16e7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybigwig/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybigwig/default.nix b/pkgs/development/python-modules/pybigwig/default.nix
index 3101066ff251..86f22baf3225 100644
--- a/pkgs/development/python-modules/pybigwig/default.nix
+++ b/pkgs/development/python-modules/pybigwig/default.nix
@@ -25,8 +25,11 @@ buildPythonPackage rec {
     zlib
   ];
 
-  nativeCheckInputs = [
+  propagatedBuildInputs = [
     numpy
+  ];
+
+  nativeCheckInputs = [
     pytestCheckHook
   ];
 
