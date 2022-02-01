From: "Berk Ozkutuk" <ozkutuk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quart: init at 0.16.2
Date: Tue, 01 Feb 2022 22:51:48 +0000
Message-ID: <157763.patch.6a1bb744c58f@nixpkgs.nixlore.dev>
In-Reply-To: <157763@nixpkgs.nixlore.dev>
References: <157763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157763/commits/6a1bb744c58f105585a1e694ab05d7a05e85a3b7
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quart/default.nix          | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/quart/default.nix

diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
new file mode 100644
index 000000000000..c34e35e67c20
--- /dev/null
+++ b/pkgs/development/python-modules/quart/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitLab
+, poetry
+, itsdangerous
+, aiofiles
+, blinker
+, click
+, hypercorn
+, jinja2
+, toml
+, werkzeug
+, hypothesis
+, pytest-asyncio
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "quart";
+  version = "0.16.2";
+  format = "pyproject";
+
+  src = fetchFromGitLab {
+    owner = "pgjones";
+    repo = pname;
+    rev = version;
+    sha256 = "1zdlcm9jnpaj4fqjir45rrjc362nfrphiy7arpz844l7h6pjh1mw";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    poetry
+  ];
+
+  propagatedBuildInputs = [
+    itsdangerous
+    aiofiles
+    blinker
+    click
+    hypercorn
+    jinja2
+    toml
+    werkzeug
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "--no-cov-on-fail" ""
+  '';
+
+  checkInputs = [
+    hypothesis
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "quart" ];
+
+  meta = with lib; {
+    description = "Quart is a Python ASGI web microframework with the same API as Flask";
+    homepage = "https://gitlab.com/pgjones/quart";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ozkutuk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53d35c6211bf..159367b18dd1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8521,6 +8521,8 @@ in {
 
   quantum-gateway = callPackage ../development/python-modules/quantum-gateway { };
 
+  quart = callPackage ../development/python-modules/quart { };
+
   querystring_parser = callPackage ../development/python-modules/querystring-parser { };
 
   questionary = callPackage ../development/python-modules/questionary { };
