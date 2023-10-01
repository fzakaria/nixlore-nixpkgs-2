From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.mne-python: 1.3.1 -> 1.5.1
Date: Sun, 01 Oct 2023 15:00:19 +0000
Message-ID: <258422.patch.8bd8019f7f1f@nixpkgs.nixlore.dev>
In-Reply-To: <258422@nixpkgs.nixlore.dev>
References: <258422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258422/commits/8bd8019f7f1f01fe0dae1dc1221f86da22e5dd58
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mne-python/default.nix     | 65 +++++++++++++------
 .../mne-python/disable-pytest-cov.patch       | 13 ++++
 2 files changed, 57 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/python-modules/mne-python/disable-pytest-cov.patch

diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
index 46bc25672e18..8baeadca2b61 100644
--- a/pkgs/development/python-modules/mne-python/default.nix
+++ b/pkgs/development/python-modules/mne-python/default.nix
@@ -1,56 +1,75 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, setuptools-scm
 , numpy
 , scipy
 , pytestCheckHook
 , pytest-timeout
-, h5py
+, pytest-harvest
 , matplotlib
-, nibabel
-, pandas
-, scikit-learn
 , decorator
 , jinja2
 , pooch
 , tqdm
-, setuptools
+, packaging
+, importlib-resources
+, lazy-loader
+, defusedxml
+, h5io
+, pymatreader
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "mne-python";
-  version = "1.3.1";
+  version = "1.5.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "mne-tools";
-    repo = pname;
+    repo = "mne-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-jvrk6m1Cd5ig2LXq6sAIbHDhmtG1gH/7WNAc7oet+tg=";
+    hash = "sha256-djVQkj8ktIOxe1xmi+XuIvdS1WdDzozgTJNJhWAhuBo=";
   };
 
+  patches = [
+    ./disable-pytest-cov.patch
+  ];
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
-    decorator
-    jinja2
-    matplotlib
     numpy
-    pooch
     scipy
-    setuptools
+    matplotlib
     tqdm
+    pooch
+    decorator
+    packaging
+    jinja2
+    lazy-loader
+    defusedxml
+  ] ++ lib.optionals (pythonOlder "3.9") [
+    importlib-resources
   ];
 
+  passthru.optional-dependencies = {
+    hdf5 = [
+      h5io
+      pymatreader
+    ];
+  };
+
   nativeCheckInputs = [
-    h5py
-    nibabel
-    pandas
     pytestCheckHook
-    scikit-learn
     pytest-timeout
-  ];
+    pytest-harvest
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   preCheck = ''
     export HOME=$TMP
@@ -58,8 +77,11 @@ buildPythonPackage rec {
     export MNE_SKIP_NETWORK_TESTS=1
   '';
 
-  # All tests pass, but Pytest hangs afterwards - probably some thread hasn't terminated
-  doCheck = false;
+  disabledTests = [
+    # touches internet
+    "test_adjacency_matches_ft"
+    "test_fetch_uncompressed_file"
+  ];
 
   pythonImportsCheck = [
     "mne"
@@ -68,6 +90,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Magnetoencephelography and electroencephalography in Python";
     homepage = "https://mne.tools";
+    changelog = "https://mne.tools/stable/whats_new.html";
     license = licenses.bsd3;
     maintainers = with maintainers; [ bcdarwin ];
   };
diff --git a/pkgs/development/python-modules/mne-python/disable-pytest-cov.patch b/pkgs/development/python-modules/mne-python/disable-pytest-cov.patch
new file mode 100644
index 000000000000..93ccba9827b6
--- /dev/null
+++ b/pkgs/development/python-modules/mne-python/disable-pytest-cov.patch
@@ -0,0 +1,13 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 8e7f70310..598d2368e 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -40,7 +40,7 @@ ignore-decorators = [
+ ]
+ 
+ [tool.pytest.ini_options]
+-addopts = """--durations=20 --doctest-modules -ra --cov-report= --tb=short \
++addopts = """--durations=20 --doctest-modules -ra --tb=short \
+     --doctest-ignore-import-errors --junit-xml=junit-results.xml \
+     --ignore=doc --ignore=logo --ignore=examples --ignore=tutorials \
+     --ignore=mne/gui/_*.py --ignore=mne/icons --ignore=tools \
