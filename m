From: "Simon Kohlmeyer" <simon.kohlmeyer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.pytest-testmon: fix build
Date: Sun, 17 Apr 2022 21:50:29 +0000
Message-ID: <169114.patch.581998a73e64@nixpkgs.nixlore.dev>
In-Reply-To: <169114@nixpkgs.nixlore.dev>
References: <169114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169114/commits/581998a73e648a93978570e70017939acb3a6f8a
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests have been removed upstream in late january:
https://github.com/tarpas/pytest-testmon/commit/decb4f4fdefeea875f4c66ff56bea29ae222b872

which means this package has been broken since 1.3.0 on March 2nd
---
 .../python-modules/pytest-testmon/default.nix       | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index d40aeb9cf645..0f8d09e597d2 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -16,16 +16,11 @@ buildPythonPackage rec {
     sha256 = "sha256-6gWWCtm/GHknhjLyRdVf42koeaSKzk5/V0173DELmj0=";
   };
 
-  propagatedBuildInputs = [ coverage ];
+  propagatedBuildInputs = [ pytest coverage ];
 
-  checkInputs = [ pytest ];
-
-  # avoid tests which try to import unittest_mixins
-  # unittest_mixins doesn't seem to be very active
-  checkPhase = ''
-    cd test
-    pytest test_{core,process_code,pytest_assumptions}.py
-  '';
+  # The project does not include tests since version 1.3.0
+  doCheck = false;
+  pythonImportsCheck = [ "testmon" ];
 
   meta = with lib; {
     homepage = "https://github.com/tarpas/pytest-testmon/";
