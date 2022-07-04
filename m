From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python310Packages.dvc-render: add missing input
Date: Mon, 04 Jul 2022 16:08:23 +0000
Message-ID: <180137.patch.1544008cf392@nixpkgs.nixlore.dev>
In-Reply-To: <180137@nixpkgs.nixlore.dev>
References: <180137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180137/commits/1544008cf3920f8adf179f33cfc2d9f78297db6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-render/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/dvc-render/default.nix b/pkgs/development/python-modules/dvc-render/default.nix
index cd944bc80961..dc7792485a8c 100644
--- a/pkgs/development/python-modules/dvc-render/default.nix
+++ b/pkgs/development/python-modules/dvc-render/default.nix
@@ -6,6 +6,7 @@
 , pytest-mock
 , pytest-test-utils
 , pythonOlder
+, setuptools-scm
 , tabulate
 }:
 
@@ -23,6 +24,12 @@ buildPythonPackage rec {
     hash = "sha256-l0efiCLoOVuSYoHWYYyu8FT1yosdFl6BeogzJyNKltw=";
   };
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     funcy
     tabulate
