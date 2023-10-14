From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] llama-cpp-python
Date: Sat, 14 Oct 2023 00:13:55 +0000
Message-ID: <260968.patch.60b17837ec79@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/60b17837ec79f6b7e3cfec0b1dc2b09840cf6ae1
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-cpp-python/default.nix              | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-cpp-python/default.nix

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
new file mode 100644
index 000000000000..3a8fd92d7ce8
--- /dev/null
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -0,0 +1,65 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, stdenv
+, darwin
+, cmake
+, ninja
+, poetry-core
+, scikit-build
+, setuptools
+, typing-extensions
+}:
+
+let
+  inherit (stdenv) isDarwin;
+  osSpecific = with darwin.apple_sdk.frameworks; if isDarwin then [ Accelerate CoreGraphics CoreVideo ] else [ ];
+  llama-cpp-pin = fetchFromGitHub {
+    owner = "ggerganov";
+    repo = "llama.cpp";
+    rev = "2e6cd4b02549e343bef3768e6b946f999c82e823";
+    hash = "sha256-VzY3e/EJ+LLx55H0wkIVoHfZ0zAShf6Y9Q3fz4xQ0V8=";
+  };
+in
+buildPythonPackage rec {
+  pname = "llama-cpp-python";
+  version = "0.1.54";
+
+  format = "pyproject";
+  src = fetchFromGitHub {
+    owner = "abetlen";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8YIMbJIMwWJWkXjnjcgR5kvSq4uBd6E/IA2xRm+W5dM=";
+  };
+
+  preConfigure = ''
+    cp -r ${llama-cpp-pin}/. ./vendor/llama.cpp
+    chmod -R +w ./vendor/llama.cpp
+  '';
+  preBuild = ''
+    cd ..
+  '';
+  buildInputs = osSpecific;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    poetry-core
+    scikit-build
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "llama_cpp" ];
+
+  meta = with lib; {
+    description = "A Python wrapper for llama.cpp";
+    homepage = "https://github.com/abetlen/llama-cpp-python";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index add324b0a4e2..dc3f1a743d78 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6424,6 +6424,8 @@ self: super: with self; {
 
   lizard = callPackage ../development/python-modules/lizard { };
 
+  llama-cpp-python = callPackage ../development/python-modules/llama-cpp-python { };
+
   llfuse = callPackage ../development/python-modules/llfuse {
     inherit (pkgs) fuse;
   };
