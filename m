From: =?utf-8?q?Jo=C3=ABl_Perras?= <joel@nerderati.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] black-macchiato: init at 1.3.0
Date: Wed, 02 Sep 2020 21:41:10 +0000
Message-ID: <96976.patch.4d7a17f844ce@nixpkgs.nixlore.dev>
In-Reply-To: <96976@nixpkgs.nixlore.dev>
References: <96976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96976/commits/4d7a17f844ce59a458a2979869959dd034b58c2c
X-GitHub-Login: jperras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Python package `black-macchiato`, which allows the usage of
`black` for subsets of an entire file.
---
 .../black-macchiato/default.nix               | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/black-macchiato/default.nix

diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
new file mode 100644
index 000000000000..130d07d61ff4
--- /dev/null
+++ b/pkgs/development/python-modules/black-macchiato/default.nix
@@ -0,0 +1,35 @@
+{ stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  pytestCheckHook,
+  black
+}:
+
+buildPythonPackage rec {
+  pname = "black-macchiato";
+  version = "1.3.0";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner  = "wbolster";
+    repo   = pname;
+    rev    = version;
+    sha256 = "0lc9w50nlbmlzj44krk7kxcia202fhybbnwfh77xixlc7vb4rayl";
+  };
+
+  propagatedBuildInputs = [ black ];
+
+  checkInputs = [ pytestCheckHook black ];
+
+  pythonImportsCheck = [ "black" ];
+
+  meta = with stdenv.lib; {
+    description = "This is a small utility built on top of the black Python code formatter to enable formatting of partial files";
+    homepage    = "https://github.com/wbolster/black-macchiato";
+    license     = licenses.bsd3;
+    maintainers = with maintainers; [ jperras ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ea6814f75e4..a939af56362a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10552,6 +10552,8 @@ in
 
   black = with python3Packages; toPythonApplication black;
 
+  black-macchiato = with python3Packages; toPythonApplication black-macchiato;
+
   blackmagic = callPackage ../development/tools/misc/blackmagic { };
 
   bloaty = callPackage ../development/tools/bloaty { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6ce5710f8ab..adce91c3fffb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -840,6 +840,8 @@ in {
 
   black = callPackage ../development/python-modules/black { };
 
+  black-macchiato = callPackage ../development/python-modules/black-macchiato { };
+
   bleach = callPackage ../development/python-modules/bleach { };
 
   bleak = callPackage ../development/python-modules/bleak { };
