From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.setuptools-scm: fix in python 3.7
Date: Mon, 31 Oct 2022 07:29:14 +0000
Message-ID: <198753.patch.d6875837436c@nixpkgs.nixlore.dev>
In-Reply-To: <198753@nixpkgs.nixlore.dev>
References: <198753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198753/commits/d6875837436c399b7b496c490502c2d8871a9492
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to remove the dependency on importlib-metadata specified within
setup.cfg, since importlib-metadata depends on setuptools-scm.
---
 .../python-modules/setuptools-scm/default.nix    | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
index b4e8cc5afa62..d9663844d8f9 100644
--- a/pkgs/development/python-modules/setuptools-scm/default.nix
+++ b/pkgs/development/python-modules/setuptools-scm/default.nix
@@ -1,6 +1,7 @@
 { buildPythonPackage
 , callPackage
 , fetchPypi
+, pythonOlder
 , packaging
 , typing-extensions
 , tomli
@@ -15,12 +16,25 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "setuptools_scm";
     inherit version;
-    sha256 = "sha256-Ax4Tr3cdb4krlBrbbqBFRbv5Hrxc5ox4qvP/9uH7SEQ=";
+    hash = "sha256-Ax4Tr3cdb4krlBrbbqBFRbv5Hrxc5ox4qvP/9uH7SEQ=";
   };
 
+  # We need to remove importlib-metadata as a dependency when using Python 3.7
+  # because it depends on setuptools_scm, and we build both from source.
+  #
+  # This still bootstraps because of:
+  #
+  #   https://github.com/pypa/setuptools_scm/pull/724
+  #
+  postPatch = lib.optionalString (pythonOlder "3.8") ''
+    substituteInPlace setup.cfg --replace "importlib-metadata;python_version < '3.8'" ""
+  '';
+
   propagatedBuildInputs = [
     packaging
     typing-extensions
+    # Once 7.0.6+ of setuptools_scm is released, make tomli only a dependency
+    # when Python < 3.11. See https://github.com/pypa/setuptools_scm/pull/748.
     tomli
     setuptools
   ];
