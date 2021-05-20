From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pyinquirer: init at 1.0.3
Date: Thu, 20 May 2021 02:49:59 +0000
Message-ID: <123760.patch.92bed8334a50@nixpkgs.nixlore.dev>
In-Reply-To: <123760@nixpkgs.nixlore.dev>
References: <123760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760/commits/92bed8334a508ea25363a0ce3520b47d91dc1f4d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinquirer/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyinquirer/default.nix

diff --git a/pkgs/development/python-modules/pyinquirer/default.nix b/pkgs/development/python-modules/pyinquirer/default.nix
new file mode 100644
index 000000000000..f65ef597eb93
--- /dev/null
+++ b/pkgs/development/python-modules/pyinquirer/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, prompt_toolkit1
+, regex
+, pygments
+, pytest-html
+, pytest-xdist
+, pytestCheckHook
+, ptyprocess
+}:
+
+buildPythonPackage rec {
+  pname = "PyInquirer";
+  version = "1.0.3";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "CITGuru";
+    repo = pname;
+    rev = version;
+    sha256 = "1qv2bfcmnnblzysksgp6qd9ipm6hrk9vjm72ava869qhcfn11zni";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "prompt_toolkit==1.0.14" "prompt_toolkit<2.0"
+  '';
+
+  propagatedBuildInputs = [
+    prompt_toolkit1
+    pygments
+    regex
+  ];
+
+  # The tests have been in a broken state for a while, with gems like this:
+  #   AssertionError: assert '? Do you like bacon?  No\n' == '? Do you lik...pizza?  (y/N)'
+  doCheck = false;
+
+  checkInputs = [
+    pytest-html
+    pytest-xdist
+    pytestCheckHook
+    ptyprocess
+  ];
+
+  pythonImportsCheck = [
+    "PyInquirer"
+  ];
+
+  meta = with lib; {
+    description = "A Python module for common interactive command line user interfaces";
+    homepage = "https://github.com/CITGuru/PyInquirer";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b855e3e4741a..35bd52e00001 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5749,6 +5749,8 @@ in {
 
   pyinputevent = callPackage ../development/python-modules/pyinputevent { };
 
+  pyinquirer = callPackage ../development/python-modules/pyinquirer { };
+
   pyinsteon = callPackage ../development/python-modules/pyinsteon { };
 
   pyintesishome = callPackage ../development/python-modules/pyintesishome { };
