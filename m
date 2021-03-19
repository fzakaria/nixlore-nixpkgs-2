From: "Ivan Babrou" <github@ivan.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pylint: fix build on darwin
Date: Fri, 19 Mar 2021 02:41:20 +0000
Message-ID: <116814.patch.12238b08ef34@nixpkgs.nixlore.dev>
In-Reply-To: <116814@nixpkgs.nixlore.dev>
References: <116814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116814/commits/12238b08ef347c3e6118e97daadc6ac05efc48b0
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test no longer exists after #112908:

```
Disabled tests path "pylint/test/test_functional.py" does not exist. Aborting
```
---
 pkgs/development/python-modules/pylint/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index a7606de3f347..43183482eceb 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -63,8 +63,6 @@ buildPythonPackage rec {
     "test_py3k_jobs_option"
   ];
 
-  disabledTestPaths = lib.optional stdenv.isDarwin "pylint/test/test_functional.py";
-
   meta = with lib; {
     homepage = "https://pylint.pycqa.org/";
     description = "A bug and style checker for Python";
