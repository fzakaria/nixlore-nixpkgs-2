From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.pytest-instafail: add changelog to meta
Date: Sun, 02 Apr 2023 10:01:25 +0000
Message-ID: <224347.patch.3ebf1a36f6a3@nixpkgs.nixlore.dev>
In-Reply-To: <224347@nixpkgs.nixlore.dev>
References: <224347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224347/commits/3ebf1a36f6a3ee6ce62fdab5ada7d86a0ea167f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use lib
---
 .../python-modules/pytest-instafail/default.nix           | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-instafail/default.nix b/pkgs/development/python-modules/pytest-instafail/default.nix
index 50342ca518c4..69b9a8b17c8e 100644
--- a/pkgs/development/python-modules/pytest-instafail/default.nix
+++ b/pkgs/development/python-modules/pytest-instafail/default.nix
@@ -15,10 +15,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "pytest_instafail" ];
-  meta = {
+
+  meta = with lib; {
     description = "pytest plugin that shows failures and errors instantly instead of waiting until the end of test session";
     homepage = "https://github.com/pytest-dev/pytest-instafail";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.jacg ];
+    changelog = "https://github.com/pytest-dev/pytest-instafail/blob/v${version}/CHANGES.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jacg ];
   };
 }
