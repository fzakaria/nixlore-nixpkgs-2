From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.dvclive: add missing input
Date: Sun, 22 Jan 2023 10:19:51 +0000
Message-ID: <212070.patch.641051ae5bcc@nixpkgs.nixlore.dev>
In-Reply-To: <212070@nixpkgs.nixlore.dev>
References: <212070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212070/commits/641051ae5bcc67f95420fc815f1da8e03ad83533
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvclive/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvclive/default.nix b/pkgs/development/python-modules/dvclive/default.nix
index f3a3c4596608..a62c459ef379 100644
--- a/pkgs/development/python-modules/dvclive/default.nix
+++ b/pkgs/development/python-modules/dvclive/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , pytestCheckHook
 , pythonOlder
+, ruamel-yaml
 , setuptools
 , tabulate
 }:
@@ -28,8 +29,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     dvc-render
-    tabulate # will be available as dvc-render.optional-dependencies.table
-  ];
+    ruamel-yaml
+  ] ++ dvc-render.optional-dependencies.table;
 
   # Circular dependency with dvc
   doCheck = false;
