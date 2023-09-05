From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyenphase: init at 1.9.1
Date: Tue, 05 Sep 2023 21:20:03 +0000
Message-ID: <253516.patch.618e9a86e161@nixpkgs.nixlore.dev>
In-Reply-To: <253516@nixpkgs.nixlore.dev>
References: <253516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253516/commits/618e9a86e16117ad0b437b461ba674a6ba97c03e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyenphase/pyenphase
---
 .../python-modules/pyenphase/default.nix      | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyenphase/default.nix

diff --git a/pkgs/development/python-modules/pyenphase/default.nix b/pkgs/development/python-modules/pyenphase/default.nix
new file mode 100644
index 0000000000000..9861c376bb645
--- /dev/null
+++ b/pkgs/development/python-modules/pyenphase/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, awesomeversion
+, buildPythonPackage
+, envoy-utils
+, fetchFromGitHub
+, httpx
+, lxml
+, orjson
+, poetry-core
+, pyjwt
+, pytest-asyncio
+, pytestCheckHook
+, pythonOlder
+, respx
+, syrupy
+, tenacity
+}:
+
+buildPythonPackage rec {
+  pname = "pyenphase";
+  version = "1.9.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "pyenphase";
+    repo = "pyenphase";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-6ThUly9ITs2UMCCBFTyKSNnD5Y87GmBA+iaTjk/mJWw=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace " --cov=pyenphase --cov-report=term-missing:skip-covered" ""
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    awesomeversion
+    envoy-utils
+    httpx
+    lxml
+    orjson
+    pyjwt
+    tenacity
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    respx
+    syrupy
+  ];
+
+  pythonImportsCheck = [
+    "pyenphase"
+  ];
+
+  meta = with lib; {
+    description = "Library to control enphase envoy";
+    homepage = "https://github.com/pyenphase/pyenphase";
+    changelog = "https://github.com/pyenphase/pyenphase/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f096bc9503d8e..6541327376dc7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9046,6 +9046,8 @@ self: super: with self; {
     inherit (pkgs) enchant2;
   };
 
+  pyenphase = callPackage ../development/python-modules/pyenphase { };
+
   pyenvisalink = callPackage ../development/python-modules/pyenvisalink { };
 
   pyephember = callPackage ../development/python-modules/pyephember { };
