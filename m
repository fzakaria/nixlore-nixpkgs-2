From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.hypothesis: run tests
Date: Thu, 14 Jul 2022 21:17:01 +0000
Message-ID: <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
In-Reply-To: <181518@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518/commits/fd05c6b7b4060a564be384d4afa464852316f6e1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hypothesis/default.nix     | 131 ++++++++++--------
 1 file changed, 70 insertions(+), 61 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index b3f93e03f283..1e1491675fb6 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -4,7 +4,6 @@
 , attrs
 , exceptiongroup
 , pexpect
-, doCheck ? true
 , pytestCheckHook
 , pytest-xdist
 , sortedcontainers
@@ -17,76 +16,86 @@
 , enableDocumentation ? true
 }:
 
-buildPythonPackage rec {
-  pname = "hypothesis";
-  version = "6.68.2";
-  outputs = [ "out" ] ++ lib.optional enableDocumentation "doc";
-  format = "setuptools";
+let
+  self = buildPythonPackage rec {
+    pname = "hypothesis";
+    version = "6.68.2";
+    outputs = [ "out" ] ++ lib.optional enableDocumentation "doc";
+    format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+    disabled = pythonOlder "3.7";
 
-  src = fetchFromGitHub {
-    owner = "HypothesisWorks";
-    repo = "hypothesis";
-    rev = "hypothesis-python-${version}";
-    hash = "sha256-SgX8esTyC3ulFIv9mZJUoBA5hiv7Izr2hyD+NOudkpE=";
-  };
+    src = fetchFromGitHub {
+      owner = "HypothesisWorks";
+      repo = "hypothesis";
+      rev = "hypothesis-python-${version}";
+      hash = "sha256-SgX8esTyC3ulFIv9mZJUoBA5hiv7Izr2hyD+NOudkpE=";
+    };
+
+    # I tried to package sphinx-selective-exclude, but it throws
+    # error about "module 'sphinx' has no attribute 'directives'".
+    #
+    # It probably has to do with monkey-patching internals of Sphinx.
+    # On bright side, this extension does not introduces new commands,
+    # only changes "::only" command, so we probably okay with stock
+    # implementation.
+    #
+    # I wonder how upstream of "hypothesis" builds documentation.
+    postPatch = ''
+      sed -i -e '/sphinx_selective_exclude.eager_only/ d' docs/conf.py
+    '';
+
+    sourceRoot = "${src.name}/hypothesis-python";
 
-  # I tried to package sphinx-selective-exclude, but it throws
-  # error about "module 'sphinx' has no attribute 'directives'".
-  #
-  # It probably has to do with monkey-patching internals of Sphinx.
-  # On bright side, this extension does not introduces new commands,
-  # only changes "::only" command, so we probably okay with stock
-  # implementation.
-  #
-  # I wonder how upstream of "hypothesis" builds documentation.
-  postPatch = ''
-    sed -i -e '/sphinx_selective_exclude.eager_only/ d' docs/conf.py
-  '';
+    nativeBuildInputs = lib.optionals enableDocumentation [
+      sphinxHook
+      sphinx-rtd-theme
+      sphinx-hoverxref
+      sphinx-codeautolink
+    ];
 
-  postUnpack = "sourceRoot=$sourceRoot/hypothesis-python";
+    propagatedBuildInputs = [
+      attrs
+      sortedcontainers
+    ] ++ lib.optionals (pythonOlder "3.11") [
+      exceptiongroup
+    ];
 
-  nativeBuildInputs = lib.optionals enableDocumentation [
-    sphinxHook
-    sphinx-rtd-theme
-    sphinx-hoverxref
-    sphinx-codeautolink
-  ];
+    nativeCheckInputs = [
+      pexpect
+      pytest-xdist
+      pytestCheckHook
+    ];
 
-  propagatedBuildInputs = [
-    attrs
-    sortedcontainers
-  ] ++ lib.optionals (pythonOlder "3.11") [
-    exceptiongroup
-  ];
+    # Avoid cyclic dependency with pytest
+    doCheck = false;
 
-  nativeCheckInputs = [
-    pexpect
-    pytest-xdist
-    pytestCheckHook
-  ];
+    # avoid coverage, and allow for xdist to be used
+    preCheck = ''
+      rm tox.ini
 
-  inherit doCheck;
+      export HOME=$TMPDIR
+    '';
 
-  # This file changes how pytest runs and breaks it
-  preCheck = ''
-    rm tox.ini
-  '';
+    pytestFlagsArray = [
+      "tests/cover"
+      "-o cache_dir=$HOME/pytest-cache"
+    ];
 
-  pytestFlagsArray = [
-    "tests/cover"
-  ];
+    pythonImportsCheck = [
+      "hypothesis"
+    ];
 
-  pythonImportsCheck = [
-    "hypothesis"
-  ];
+    passthru.tests.hypothesisWithTests = self.overrideAttrs (_: {
+      doCheck = true;
+    });
 
-  meta = with lib; {
-    description = "Library for property based testing";
-    homepage = "https://github.com/HypothesisWorks/hypothesis";
-    changelog = "https://hypothesis.readthedocs.io/en/latest/changes.html#v${lib.replaceStrings [ "." ] [ "-" ] version}";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ SuperSandro2000 ];
+    meta = with lib; {
+      description = "Library for property based testing";
+      homepage = "https://github.com/HypothesisWorks/hypothesis";
+      changelog = "https://hypothesis.readthedocs.io/en/latest/changes.html#v${lib.replaceStrings [ "." ] [ "-" ] version}";
+      license = licenses.mpl20;
+      maintainers = with maintainers; [ SuperSandro2000 ];
+    };
   };
-}
+in self
