From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: allow adding plugins
Date: Tue, 17 Jan 2023 12:29:12 +0000
Message-ID: <211231.patch.2c9610255b28@nixpkgs.nixlore.dev>
In-Reply-To: <211231@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231/commits/2c9610255b287f28483180faa45bafb5fb44bc25
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a wrapper for Poetry instead of manually unpropagating things,
which also allows using unwrapped Poetry as an input when necessary.

Also add poetry-plugin-up as an example.
---
 .../package-management/poetry/default.nix     | 262 ++++++++++--------
 .../poetry/plugins/default.nix                |  10 +
 .../plugins/poetry-plugin-up/default.nix      |  43 +++
 3 files changed, 202 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/tools/package-management/poetry/plugins/default.nix
 create mode 100644 pkgs/tools/package-management/poetry/plugins/poetry-plugin-up/default.nix

diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index 069b6f24eaa5..8842596d7363 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -3,6 +3,7 @@
 , python3
 , fetchFromGitHub
 , installShellFiles
+, runCommand
 }:
 
 let
@@ -18,118 +19,153 @@ let
       });
     };
   };
-in python.pkgs.buildPythonApplication rec {
-  pname = "poetry";
-  version = "1.3.2";
-  format = "pyproject";
-
-  disabled = python.pkgs.pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "python-poetry";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-12EiEGI9Vkb6EUY/W2KWeLigxWra1Be4ozvi8njBpEU=";
-  };
 
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  propagatedBuildInputs = with python.pkgs; [
-    cachecontrol
-    cleo
-    crashtest
-    dulwich
-    filelock
-    html5lib
-    jsonschema
-    keyring
-    packaging
-    pexpect
-    pkginfo
-    platformdirs
-    poetry-core
-    poetry-plugin-export
-    requests
-    requests-toolbelt
-    shellingham
-    tomlkit
-    trove-classifiers
-    virtualenv
-  ] ++ lib.optionals (stdenv.isDarwin) [
-    xattr
-  ] ++ lib.optionals (pythonOlder "3.11") [
-    tomli
-  ] ++ lib.optionals (pythonOlder "3.10") [
-    importlib-metadata
-  ] ++ lib.optionals (pythonOlder "3.8") [
-    backports-cached-property
-  ] ++ cachecontrol.optional-dependencies.filecache;
-
-  postInstall = ''
-    installShellCompletion --cmd poetry \
-      --bash <($out/bin/poetry completions bash) \
-      --fish <($out/bin/poetry completions fish) \
-      --zsh <($out/bin/poetry completions zsh) \
-  '';
-
-  # Propagating dependencies leaks them through $PYTHONPATH which causes issues
-  # when used in nix-shell.
-  postFixup = ''
-    rm $out/nix-support/propagated-build-inputs
-  '';
-
-  nativeCheckInputs = with python.pkgs; [
-    cachy
-    deepdiff
-    flatdict
-    pytestCheckHook
-    httpretty
-    pytest-mock
-    pytest-xdist
-  ];
-
-  preCheck = (''
-    export HOME=$TMPDIR
-  '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
-    # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
-    export no_proxy='*';
-  '');
-
-  postCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
-    unset no_proxy
-  '';
-
-  disabledTests = [
-    # touches network
-    "git"
-    "solver"
-    "load"
-    "vcs"
-    "prereleases_if_they_are_compatible"
-    "test_executor"
-    # requires git history to work correctly
-    "default_with_excluded_data"
-    # toml ordering has changed
-    "lock"
-    # fs permission errors
-    "test_builder_should_execute_build_scripts"
-  ] ++ lib.optionals (python.pythonAtLeast "3.10") [
-    # RuntimeError: 'auto_spec' might be a typo; use unsafe=True if this is intended
-    "test_info_setup_complex_pep517_error"
-  ];
-
-  # Allow for package to use pep420's native namespaces
-  pythonNamespaces = [
-    "poetry"
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/python-poetry/poetry/blob/${src.rev}/CHANGELOG.md";
-    homepage = "https://python-poetry.org/";
-    description = "Python dependency management and packaging made easy";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jakewaksbaum dotlambda ];
+  unwrapped = python.pkgs.buildPythonApplication rec {
+    pname = "poetry";
+    version = "1.3.2";
+    format = "pyproject";
+
+    disabled = python.pkgs.pythonOlder "3.7";
+
+    src = fetchFromGitHub {
+      owner = "python-poetry";
+      repo = pname;
+      rev = "refs/tags/${version}";
+      hash = "sha256-12EiEGI9Vkb6EUY/W2KWeLigxWra1Be4ozvi8njBpEU=";
+    };
+
+    propagatedBuildInputs = with python.pkgs; [
+      cachecontrol
+      cleo
+      crashtest
+      dulwich
+      filelock
+      html5lib
+      jsonschema
+      keyring
+      packaging
+      pexpect
+      pkginfo
+      platformdirs
+      poetry-core
+      poetry-plugin-export
+      requests
+      requests-toolbelt
+      shellingham
+      tomlkit
+      trove-classifiers
+      virtualenv
+    ] ++ lib.optionals (stdenv.isDarwin) [
+      xattr
+    ] ++ lib.optionals (pythonOlder "3.11") [
+      tomli
+    ] ++ lib.optionals (pythonOlder "3.10") [
+      importlib-metadata
+    ] ++ lib.optionals (pythonOlder "3.8") [
+      backports-cached-property
+    ] ++ cachecontrol.optional-dependencies.filecache;
+
+    nativeCheckInputs = with python.pkgs; [
+      cachy
+      deepdiff
+      flatdict
+      pytestCheckHook
+      httpretty
+      pytest-mock
+      pytest-xdist
+    ];
+
+    preCheck = (''
+      export HOME=$TMPDIR
+    '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+      # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
+      export no_proxy='*';
+    '');
+
+    postCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+      unset no_proxy
+    '';
+
+    disabledTests = [
+      # touches network
+      "git"
+      "solver"
+      "load"
+      "vcs"
+      "prereleases_if_they_are_compatible"
+      "test_executor"
+      # requires git history to work correctly
+      "default_with_excluded_data"
+      # toml ordering has changed
+      "lock"
+      # fs permission errors
+      "test_builder_should_execute_build_scripts"
+    ] ++ lib.optionals (python.pythonAtLeast "3.10") [
+      # RuntimeError: 'auto_spec' might be a typo; use unsafe=True if this is intended
+      "test_info_setup_complex_pep517_error"
+    ];
+
+    # Allow for package to use pep420's native namespaces
+    pythonNamespaces = [
+      "poetry"
+    ];
+
+    meta = with lib; {
+      changelog = "https://github.com/python-poetry/poetry/blob/${src.rev}/CHANGELOG.md";
+      homepage = "https://python-poetry.org/";
+      description = "Python dependency management and packaging made easy";
+      license = licenses.mit;
+      maintainers = with maintainers; [ jakewaksbaum dotlambda ];
+    };
   };
-}
+
+  wrapPoetry = { plugins ? [] }: let
+    wrapNoPlugins = ''
+      ln -s ${unwrapped}/bin/poetry $out/bin/poetry
+    '';
+
+    wrapWithPlugins = ''
+      buildPythonPath $plugins
+      makeWrapper ${unwrapped}/bin/poetry $out/bin/poetry --suffix PYTHONPATH : "$program_PYTHONPATH"
+    '';
+
+    wrap = if plugins == [] then wrapNoPlugins else wrapWithPlugins;
+
+    wrapper = runCommand "poetry-wrapped" {
+      pname = "poetry-wrapped";
+
+      inherit plugins;
+      inherit (unwrapped) version meta;
+
+      passthru = {
+        inherit unwrapped python;
+        withPlugins = selector: let
+          pluginsSet = python.pkgs.callPackage ./plugins {
+            inherit python;
+            poetry = unwrapped;
+          };
+          chosenPlugins = selector pluginsSet;
+        in wrapPoetry { plugins = chosenPlugins; };
+      };
+
+      nativeBuildInputs = [
+        python.pkgs.wrapPython
+        installShellFiles
+      ];
+    }
+    # Only include the binary and the completions in the wrapper,
+    # so we don't accidentally drag in unrelated Python dependencies.
+    #
+    # Also, generate completions with the wrapped poetry so plugin commands are included.
+    ''
+      mkdir -p $out/bin
+      ${wrap}
+
+      installShellCompletion --cmd poetry \
+        --bash <($out/bin/poetry completions bash) \
+        --fish <($out/bin/poetry completions fish) \
+        --zsh <($out/bin/poetry completions zsh) \
+    '';
+  in wrapper;
+in
+  wrapPoetry {}
diff --git a/pkgs/tools/package-management/poetry/plugins/default.nix b/pkgs/tools/package-management/poetry/plugins/default.nix
new file mode 100644
index 000000000000..47801fc7ebf9
--- /dev/null
+++ b/pkgs/tools/package-management/poetry/plugins/default.nix
@@ -0,0 +1,10 @@
+{ python, poetry }:
+
+let
+  callPackage = python.pkgs.newScope self;
+
+  self = {
+    inherit poetry;
+    poetry-plugin-up = callPackage ./poetry-plugin-up { };
+  };
+in self
diff --git a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up/default.nix b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up/default.nix
new file mode 100644
index 000000000000..e84546573dac
--- /dev/null
+++ b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, poetry-core
+, pytestCheckHook
+, pytest-mock
+, poetry
+}:
+
+buildPythonPackage rec {
+  pname = "poetry-plugin-up";
+  version = "0.2.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "MousaZeidBaker";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-16p0emvgWa56Km8U5HualCSStbulqyINbC3Jez9Y1n0=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+    poetry
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = with lib; {
+    description = "Poetry plugin to simplify package updates";
+    homepage = "https://github.com/MousaZeidBaker/poetry-plugin-up";
+    changelog = "https://github.com/MousaZeidBaker/poetry-plugin-up/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = [ maintainers.k900 ];
+  };
+}
