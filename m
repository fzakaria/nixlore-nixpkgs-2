From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP python3.pkgs.jax: init
Date: Mon, 22 Jun 2020 13:40:46 +0000
Message-ID: <91286.patch.af9e8ba0c82e@nixpkgs.nixlore.dev>
In-Reply-To: <91286@nixpkgs.nixlore.dev>
References: <91286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91286/commits/af9e8ba0c82ea8cbce56124077001d82770cfbc7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jax/default.nix            | 30 ++++++++
 .../python-modules/jaxlib/default.nix         | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/python-modules/jax/default.nix
 create mode 100644 pkgs/development/python-modules/jaxlib/default.nix

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
new file mode 100644
index 000000000000..16db8ce1a8fa
--- /dev/null
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+, absl-py
+, jaxlib
+, opt-einsum
+}:
+
+buildPythonPackage rec {
+  pname = "jax";
+  version = "0.1.70";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "76e653cc09166d4073cdf85afb18d33b662c0e7c344d49bdb52b5837fa01a4ad";
+  };
+
+  propagatedBuildInputs = [
+    absl-py
+    jaxlib
+    opt-einsum
+  ];
+
+  meta = {
+    description = "Differentiate, compile, and transform Numpy code";
+    homepage = "https://github.com/google/jax";
+    license = lib.licenses.asl20;  
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
new file mode 100644
index 000000000000..20dbe5aa7a3f
--- /dev/null
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -0,0 +1,74 @@
+{ lib
+
+, buildBazelPackage
+, bazel
+
+, buildPythonPackage
+, fetchFromGitHub
+, python
+
+, cython
+
+, numpy
+, scipy
+, six
+}:
+
+let
+
+  pname = "jaxlib";
+  version = "0.1.49";
+
+  meta = {
+    description = "XLA library for JAX";
+    homepage = "https://github.com/google/jax";
+    license = lib.licenses.asl20;    
+  };
+
+  bazel-build = buildBazelPackage {
+    name = "bazel-build-${pname}-${version}";
+
+    bazel = bazel;
+
+    src = fetchFromGitHub {
+        owner = "google";
+        repo = "jax";
+        rev = "${pname}-v${version}";
+        sha256 = "1j792snw70l1pgqyqrpidg686140z1xmd2i7bj61yl4rnyxdr842";
+    };
+
+    nativeBuildInputs = [
+        cython
+    ];
+
+    propagatedBuildInputs = [
+        numpy
+        scipy
+        six
+    ];
+
+    bazelTarget = "//jaxlib";
+
+    buildAttrs = {
+      outputs = [ "out" ];
+    };
+
+    fetchAttrs = {
+      sha256 = "09j57w6kc0vkfcdwr0qggy3qgrgq82kfa2jrwvvcnij4bl3wj40l";
+    };
+
+    inherit meta;
+  };
+
+
+
+  python-package = buildPythonPackage rec {
+    inherit pname version;
+    format = "other";
+
+    src = bazel-build;
+
+    inherit meta;
+  };
+
+in python-package
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4d4a3ad052bf..43a1ae862c1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3049,6 +3049,10 @@ in {
 
   JayDeBeApi = callPackage ../development/python-modules/JayDeBeApi {};
 
+  jax = callPackage ../development/python-modules/jax { };
+  
+  jaxlib = callPackage ../development/python-modules/jaxlib { };
+
   jdcal = callPackage ../development/python-modules/jdcal { };
 
   jieba = callPackage ../development/python-modules/jieba { };
