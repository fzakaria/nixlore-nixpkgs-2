From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.python-decouple: init at 3.6
Date: Sat, 15 Oct 2022 20:08:23 +0000
Message-ID: <196189.patch.e2df2572d6a8@nixpkgs.nixlore.dev>
In-Reply-To: <196189@nixpkgs.nixlore.dev>
References: <196189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196189/commits/e2df2572d6a8f1d206e405ba4b57c44467883556
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-decouple/default.nix               | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-decouple/default.nix

diff --git a/pkgs/development/python-modules/python-decouple/default.nix b/pkgs/development/python-modules/python-decouple/default.nix
new file mode 100644
index 000000000000..75a2d4143d09
--- /dev/null
+++ b/pkgs/development/python-modules/python-decouple/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, docutils
+, mock
+, pygments
+, twine
+, pytestCheckHook
+}:
+
+let python-decouple = buildPythonPackage rec {
+  pname = "python-decouple";
+  version = "3.6";
+
+  src = fetchFromGitHub {
+    owner = "henriquebastos";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Ll0MZb4FaNFF/jvCfj4TkuoAi4m448KaOU3ykvKPbSo=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "==" ">="
+  '';
+
+  propagatedBuildInputs = [
+    docutils
+    mock
+    pygments
+    twine
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "decouple"
+  ];
+
+  doCheck = false;
+
+  passthru.tests = {
+    default = python-decouple.overridePythonAttrs (oldAttrs: {
+      doCheck = true;
+    });
+  };
+
+  meta = with lib; {
+    description = "Strict separation of config from code";
+    homepage = "https://github.com/henriquebastos/python-decouple";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      yuu
+    ];
+  };
+}; in python-decouple
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5823cd11d4ac..e23e69dda820 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9014,6 +9014,8 @@ in {
 
   python-dbusmock = callPackage ../development/python-modules/python-dbusmock { };
 
+  python-decouple = callPackage ../development/python-modules/python-decouple { };
+
   pythondialog = callPackage ../development/python-modules/pythondialog { };
 
   python-didl-lite = callPackage ../development/python-modules/python-didl-lite { };
