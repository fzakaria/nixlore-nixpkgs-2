From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-language-server: remove
Date: Wed, 03 Aug 2022 22:59:53 +0000
Message-ID: <185071.patch.459e041236e0@nixpkgs.nixlore.dev>
In-Reply-To: <185071@nixpkgs.nixlore.dev>
References: <185071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185071/commits/459e041236e04abd7a52058b806ecc4282894897
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-lanugage-server hasn't been updated for almost 2 years, and
doesn't support any python version later than v3.9. python-lsp-server
is a community fork that should be used instead.

Closes #151659
---
 .../python-language-server/default.nix        | 93 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 95 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-language-server/default.nix

diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
deleted file mode 100644
index e0de396b7c76..000000000000
--- a/pkgs/development/python-modules/python-language-server/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pythonAtLeast, pythonOlder, isPy27
-, backports_functools_lru_cache ? null, configparser ? null, futures ? null, future, jedi, pluggy, python-jsonrpc-server, flake8
-, pytestCheckHook, mock, pytest-cov, coverage, setuptools, ujson, flaky
-, # Allow building a limited set of providers, e.g. ["pycodestyle"].
-  providers ? ["*"]
-  # The following packages are optional and
-  # can be overwritten with null as your liking.
-, autopep8 ? null
-, mccabe ? null
-, pycodestyle ? null
-, pydocstyle ? null
-, pyflakes ? null
-, pylint ? null
-, rope ? null
-, yapf ? null
-}:
-
-let
-  withProvider = p: builtins.elem "*" providers || builtins.elem p providers;
-in
-
-buildPythonPackage rec {
-  pname = "python-language-server";
-  version = "0.36.2";
-  # https://github.com/palantir/python-language-server/issues/896#issuecomment-752790868
-  disabled = pythonAtLeast "3.9";
-
-  src = fetchFromGitHub {
-    owner = "palantir";
-    repo = "python-language-server";
-    rev = version;
-    sha256 = "07x6jr4z20jxn03bxblwc8vk0ywha492cgwfhj7q97nb5cm7kx0q";
-  };
-
-  postPatch = ''
-    # Reading the changelog I don't expect an API break in pycodestyle and pyflakes
-    substituteInPlace setup.py \
-      --replace "pycodestyle>=2.6.0,<2.7.0" "pycodestyle>=2.6.0,<2.8.0" \
-      --replace "jedi>=0.17.2,<0.18.0" "jedi>=0.17.2,<0.19.0" \
-      --replace "pyflakes>=2.2.0,<2.3.0" "pyflakes>=2.2.0,<2.4.0"
-  '';
-
-  propagatedBuildInputs = [ setuptools jedi pluggy future python-jsonrpc-server ujson ]
-    ++ lib.optional (withProvider "autopep8") autopep8
-    ++ lib.optional (withProvider "mccabe") mccabe
-    ++ lib.optional (withProvider "pycodestyle") pycodestyle
-    ++ lib.optional (withProvider "pydocstyle") pydocstyle
-    ++ lib.optional (withProvider "pyflakes") pyflakes
-    ++ lib.optional (withProvider "pylint") pylint
-    ++ lib.optional (withProvider "rope") rope
-    ++ lib.optional (withProvider "yapf") yapf
-    ++ lib.optional isPy27 configparser
-    ++ lib.optionals (pythonOlder "3.2") [ backports_functools_lru_cache futures ];
-
-  # The tests require all the providers, disable otherwise.
-  doCheck = providers == ["*"];
-
-  checkInputs = [
-    pytestCheckHook mock pytest-cov coverage flaky
-    # Do not propagate flake8 or it will enable pyflakes implicitly
-    flake8
-    # rope is technically a dependency, but we don't add it by default since we
-    # already have jedi, which is the preferred option
-    rope
-  ];
-
-  dontUseSetuptoolsCheck = true;
-
-  preCheck = ''
-    export HOME=$TEMPDIR
-  '';
-
-  # Tests failed since update to 0.31.8
-  disabledTests = [
-    "test_pyqt_completion"
-    "test_numpy_completions"
-    "test_pandas_completions"
-    "test_matplotlib_completions"
-    "test_snippet_parsing"
-    "test_numpy_hover"
-    "test_symbols"
-  ] ++ lib.optional isPy27 "test_flake8_lint";
-
-  meta = with lib; {
-    homepage = "https://github.com/palantir/python-language-server";
-    description = "An implementation of the Language Server Protocol for Python";
-    license = licenses.mit;
-    maintainers = [ ];
-    # no longer maintained
-    # see https://github.com/palantir/python-language-server/pull/918#issuecomment-817361554
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b5f3a9b39a31..3ef407116a43 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -150,6 +150,7 @@ mapAliases ({
   python-lz4 = lz4; # added 2018-06-01
   python_magic = python-magic; # added 2022-05-07
   python_mimeparse = python-mimeparse; # added 2021-10-31
+  python-language-server = throw "python-language-server is no longer maintained, use the python-lsp-server community fork instead."; # Added 2022-08-03
   python-subunit = subunit; # added 2021-09-10
   pytest_xdist = pytest-xdist; # added 2021-01-04
   python_simple_hipchat = python-simple-hipchat; # added 2021-07-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2cb3b326d1d..05571ee7a30d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8638,8 +8638,6 @@ in {
 
   python_keyczar = callPackage ../development/python-modules/python_keyczar { };
 
-  python-language-server = callPackage ../development/python-modules/python-language-server { };
-
   python-ldap-test = callPackage ../development/python-modules/python-ldap-test { };
 
   python-Levenshtein = callPackage ../development/python-modules/python-levenshtein { };
