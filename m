From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.rst2ansi: init at 0.1.5
Date: Sat, 01 May 2021 08:46:20 +0000
Message-ID: <121374.patch.c9f2f4d6d368@nixpkgs.nixlore.dev>
In-Reply-To: <121374@nixpkgs.nixlore.dev>
References: <121374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121374/commits/c9f2f4d6d36809455a3af1ef01970d477cd90650
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rst2ansi/default.nix       | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/rst2ansi/default.nix

diff --git a/pkgs/development/python-modules/rst2ansi/default.nix b/pkgs/development/python-modules/rst2ansi/default.nix
new file mode 100644
index 000000000000..9a84da41f527
--- /dev/null
+++ b/pkgs/development/python-modules/rst2ansi/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, docutils
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "rst2ansi";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "Snaipe";
+    repo = "python-rst2ansi";
+    rev = "v${version}";
+    sha256 = "0h4s0g9kj6wgp8g2vsqajy3vish463za7q91k6674cdkfh9hsq46";
+  };
+
+  propagatedBuildInputs = [
+    docutils
+  ];
+
+  # Project only has templates to tests but no tests
+  doCheck = false;
+  pythonImportsCheck = [ "rst2ansi" ];
+
+  meta = with lib; {
+    description = "Python module for rendering RST";
+    homepage = "https://github.com/Snaipe/python-rst2ansi/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec7afc633ea4..5ddaed93b01f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7136,6 +7136,8 @@ in {
 
   rsa = callPackage ../development/python-modules/rsa { };
 
+  rst2ansi = callPackage ../development/python-modules/rst2ansi { };
+
   rtmidi-python = callPackage ../development/python-modules/rtmidi-python { };
 
   Rtree = callPackage ../development/python-modules/Rtree {
