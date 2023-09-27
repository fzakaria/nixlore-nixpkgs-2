From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.astropy-extension-helpers: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:17 +0000
Message-ID: <257527.patch.33b97edc7050@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/33b97edc7050d4c5c9e2fc3b41d69510298c78f5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/astropy-extension-helpers/default.nix     | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/astropy-extension-helpers/default.nix b/pkgs/development/python-modules/astropy-extension-helpers/default.nix
index d02ed1236154..1450b396d454 100644
--- a/pkgs/development/python-modules/astropy-extension-helpers/default.nix
+++ b/pkgs/development/python-modules/astropy-extension-helpers/default.nix
@@ -6,6 +6,7 @@
 , pytestCheckHook
 , pythonOlder
 , pip
+, setuptools
 , setuptools-scm
 , wheel
 }:
@@ -37,6 +38,10 @@ buildPythonPackage rec {
     wheel
   ];
 
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
     findutils
     pip
