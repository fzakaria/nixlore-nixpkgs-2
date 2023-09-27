From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.bagit: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:20 +0000
Message-ID: <257527.patch.10576b437600@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/10576b437600e09868082e3cc10168347b3867e1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bagit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/bagit/default.nix b/pkgs/development/python-modules/bagit/default.nix
index 5f15060c4e2d..17234ab601dd 100644
--- a/pkgs/development/python-modules/bagit/default.nix
+++ b/pkgs/development/python-modules/bagit/default.nix
@@ -4,6 +4,7 @@
 , gettext
 , mock
 , pytestCheckHook
+, setuptools
 , setuptools-scm
 }:
 
@@ -22,6 +23,8 @@ buildPythonPackage rec {
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
+  propagatedBuildInputs = [ setuptools ]; # needed for 'pkg_resources'
+
   nativeCheckInputs = [
     mock
     pytestCheckHook
