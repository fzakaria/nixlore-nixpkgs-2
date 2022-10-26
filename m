From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.colout: init at 0.12.0
Date: Wed, 26 Oct 2022 17:32:40 +0000
Message-ID: <197946.patch.69413671614a@nixpkgs.nixlore.dev>
In-Reply-To: <197946@nixpkgs.nixlore.dev>
References: <197946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197946/commits/69413671614a75b6903010f70a4a311369c21126
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colout/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/colout/default.nix

diff --git a/pkgs/development/python-modules/colout/default.nix b/pkgs/development/python-modules/colout/default.nix
new file mode 100644
index 000000000000..459b3f1abf9d
--- /dev/null
+++ b/pkgs/development/python-modules/colout/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, babel
+, buildPythonPackage
+, fetchFromGitHub
+, pygments
+, python3Packages
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "colout";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "nojhan";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-5ETKNo3KfncnnLTClA6BnQA7SN5KwwsLdQoozI9li7I=";
+  };
+
+  nativeBuildInputs = [
+    babel
+    pygments
+    setuptools-scm
+  ];
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  propagatedBuildInputs = [
+    babel
+    pygments
+  ];
+
+  pythonImportsCheck = [ "colout" ];
+
+  # This project does not have a unit test
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Color Up Arbitrary Command Output";
+    homepage = "https://github.com/nojhan/colout";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ badele ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a63f8797aacc..7475d0ab13e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1977,6 +1977,8 @@ self: super: with self; {
 
   colour = callPackage ../development/python-modules/colour { };
 
+  colout = callPackage ../development/python-modules/colout { };
+
   cometblue-lite = callPackage ../development/python-modules/cometblue-lite { };
 
   comm = callPackage ../development/python-modules/comm { };
