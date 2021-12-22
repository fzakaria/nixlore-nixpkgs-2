From: "Harley Wiltzer" <harley.wiltzer@mail.mcgill.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dm_haiku: init at 0.0.5 python3Packages.optax : init at 0.1.0 python3Packages.jmp : init at 0.0.2 python3Packages.chex : init at 0.1.0
Date: Wed, 22 Dec 2021 19:46:20 +0000
Message-ID: <151819.patch.ab64a1a9cbdd@nixpkgs.nixlore.dev>
In-Reply-To: <151819@nixpkgs.nixlore.dev>
References: <151819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151819/commits/ab64a1a9cbddbf846a417bb4251c5bbc01297fb8
X-GitHub-Login: harwiltz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chex/default.nix           | 51 +++++++++++++++++++
 .../python-modules/dm-haiku/default.nix       | 39 ++++++++++++++
 .../python-modules/jmp/default.nix            | 36 +++++++++++++
 .../python-modules/optax/default.nix          | 42 +++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 +++
 5 files changed, 176 insertions(+)
 create mode 100644 pkgs/development/python-modules/chex/default.nix
 create mode 100644 pkgs/development/python-modules/dm-haiku/default.nix
 create mode 100644 pkgs/development/python-modules/jmp/default.nix
 create mode 100644 pkgs/development/python-modules/optax/default.nix

diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
new file mode 100644
index 000000000000..057051522b6f
--- /dev/null
+++ b/pkgs/development/python-modules/chex/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, fetchpatch
+, numpy
+, absl-py
+, toolz
+, dm-tree
+, jax
+, jaxlib
+}:
+
+buildPythonPackage rec {
+  pname = "chex";
+  version = "0.1.0";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "deepmind";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-V8zQ9PWLvW+sG1K6893uX62XFx8l+pB7AOqBFZd+Y0Q=";
+  };
+
+  propagatedBuildInputs = [
+    absl-py
+    jax
+    jaxlib
+    dm-tree
+    toolz
+  ];
+
+  patches = [
+    (fetchpatch {
+      name = "fix-restrict-backends-tests.patch";
+      url = "https://github.com/deepmind/chex/commit/4b4b79ff028bfedc0f8e25ef2617998d81a90918.patch";
+      sha256 = "sha256-Lz2cD9z1CEq57uZqMpQhHb7mJeHd8sxA02DX/Rlor/Q=";
+    })
+  ];
+
+  pythonImportsCheck = [ "chex" ];
+
+  meta = with lib; {
+    description = "Chex is a library of utilities for helping to write JAX code.";
+    homepage = "https://chex.readthedocs.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ harwiltz ];
+  };
+}
diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
new file mode 100644
index 000000000000..42d5086740a3
--- /dev/null
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, tabulate
+, absl-py
+, jmp
+, optax
+}:
+
+buildPythonPackage rec {
+  pname = "dm-haiku";
+  version = "0.0.5";
+
+  src = fetchFromGitHub {
+    owner = "deepmind";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-ihMh0mHz1dsDthV3BAMjLZL0EUdqPTvMji1UoCaTuNU=";
+  };
+
+  propagatedBuildInputs = [
+    tabulate
+    absl-py
+    jmp
+    optax
+  ];
+
+  # Tests require huge dependencies (tensorflow for one)
+  doCheck = false;
+
+  pythonImportsCheck = [ "haiku" ];
+
+  meta = with lib; {
+    description = "JAX-based neural network library";
+    homepage = "https://dm-haiku.readthedocs.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ harwiltz ];
+  };
+}
diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
new file mode 100644
index 000000000000..a0f4d0dcf04f
--- /dev/null
+++ b/pkgs/development/python-modules/jmp/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, jax
+, jaxlib
+}:
+
+buildPythonPackage rec {
+  pname = "jmp";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "deepmind";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-t78zg6H17l/yBPxYygFjPRdclr88BoTDhPUhsEcNUM0=";
+  };
+
+  propagatedBuildInputs = [
+    jax
+    jaxlib
+  ];
+
+  # Test uses unsupported pytest
+  doCheck = false;
+
+  pythonImportsCheck = [ "jmp" ];
+
+  meta = with lib; {
+    description = "Mixed Precision library for JAX";
+    homepage = "https://github.com/deepmind/jmp";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ harwiltz ];
+  };
+}
diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
new file mode 100644
index 000000000000..737d6e18e12c
--- /dev/null
+++ b/pkgs/development/python-modules/optax/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, jax
+, jaxlib
+, chex
+}:
+
+buildPythonPackage rec {
+  pname = "optax";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "deepmind";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-uZ65DSPjt5tmAGjpOMDHBXYW6tpjPKN8f5fyP2FC1Wc=";
+  };
+
+  propagatedBuildInputs = [
+    jax
+    jaxlib
+    chex
+  ];
+
+  # Test requires flax and haiku
+  doCheck = false;
+
+  postPatch = ''
+    # These dirs are not packaged correctly
+    rm -rf docs examples
+  '';
+
+  pythonImportsCheck = [ "optax" ];
+
+  meta = with lib; {
+    description = "Gradient processing and optimization library for JAX";
+    homepage = "https://optax.readthedocs.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ harwiltz ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed9b6739da60..c42d8f9b9cb5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1531,6 +1531,8 @@ in {
 
   chevron = callPackage ../development/python-modules/chevron { };
 
+  chex = callPackage ../development/python-modules/chex { };
+
   chiabip158 = callPackage ../development/python-modules/chiabip158 { };
 
   chiapos = callPackage ../development/python-modules/chiapos { };
@@ -2299,6 +2301,8 @@ in {
 
   dmenu-python = callPackage ../development/python-modules/dmenu { };
 
+  dm-haiku = callPackage ../development/python-modules/dm-haiku { };
+
   dm-sonnet = callPackage ../development/python-modules/dm-sonnet { };
 
   dm-tree = callPackage ../development/python-modules/dm-tree { };
@@ -4075,6 +4079,8 @@ in {
 
   jmespath = callPackage ../development/python-modules/jmespath { };
 
+  jmp = callPackage ../development/python-modules/jmp { };
+
   joblib = callPackage ../development/python-modules/joblib { };
 
   johnnycanencrypt = callPackage ../development/python-modules/johnnycanencrypt {
@@ -5526,6 +5532,8 @@ in {
 
   opt-einsum = callPackage ../development/python-modules/opt-einsum { };
 
+  optax = callPackage ../development/python-modules/optax { };
+
   optuna = callPackage ../development/python-modules/optuna { };
 
   opuslib = callPackage ../development/python-modules/opuslib { };
