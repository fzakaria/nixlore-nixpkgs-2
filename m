From: "Alexander Bakker" <ab@alexbakker.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsass-python: init at 0.20.1
Date: Wed, 07 Oct 2020 09:45:41 +0000
Message-ID: <99935.patch.083330ef6d17@nixpkgs.nixlore.dev>
In-Reply-To: <99935@nixpkgs.nixlore.dev>
References: <99935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99935/commits/083330ef6d17a76e9f4b12bbca86caa36430a455
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libsass-python/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsass-python/default.nix

diff --git a/pkgs/development/python-modules/libsass-python/default.nix b/pkgs/development/python-modules/libsass-python/default.nix
new file mode 100644
index 000000000000..6d298322a7c5
--- /dev/null
+++ b/pkgs/development/python-modules/libsass-python/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, buildPythonPackage, libsass, six }:
+
+buildPythonPackage rec {
+  pname = "libsass-python";
+  version = "0.20.1";
+
+  SYSTEM_SASS = 1;
+
+  src = fetchFromGitHub {
+    owner = "sass";
+    repo = "libsass-python";
+    rev = "${version}";
+    sha256 = "1r0kgl7i6nnhgjl44sjw57k08gh2qr7l8slqih550dyxbf1akbxh";
+  };
+
+  propagatedBuildInputs = [
+    libsass six
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Sass for Python: A straightforward binding of libsass for Python.";
+    homepage    = "https://sass.github.io/libsass-python/";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ alexbakker ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4928fdd7c16e..da29c698a0e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3374,6 +3374,8 @@ in {
 
   librosa = callPackage ../development/python-modules/librosa { };
 
+  libsass-python = callPackage ../development/python-modules/libsass-python { };
+
   libsavitar = callPackage ../development/python-modules/libsavitar { };
 
   libselinux = pipe pkgs.libselinux [
