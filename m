From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytest-testmon: skip broken tests
Date: Sat, 14 Nov 2020 09:18:22 +0000
Message-ID: <103786.patch.3ae1dc6234d0@nixpkgs.nixlore.dev>
In-Reply-To: <103786@nixpkgs.nixlore.dev>
References: <103786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103786/commits/3ae1dc6234d079870f45a25e21d750904ae4e858
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the v1.0.3 PyPI tarball ships with tests that expect
pytest-testmon master instead of the v1.0.3 code.

https://github.com/tarpas/pytest-testmon/issues/158
---
 pkgs/development/python-modules/pytest-testmon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index b86947f5f758..cc9b01437d73 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -24,7 +24,10 @@ buildPythonPackage rec {
   # unittest_mixins doesn't seem to be very active
   checkPhase = ''
     cd test
-    pytest test_{core,process_code,pytest_assumptions}.py
+    # test_core.py and test_process_code.py should also be tested here, but tests
+    # were broken on version 1.0.3
+    # https://github.com/tarpas/pytest-testmon/issues/158
+    pytest test_pytest_assumptions.py
   '';
 
   meta = with lib; {
