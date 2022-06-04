From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.softlayer-zeep: init at 5.0.0
Date: Sat, 04 Jun 2022 20:16:04 +0000
Message-ID: <176287.patch.49c3be008656@nixpkgs.nixlore.dev>
In-Reply-To: <176287@nixpkgs.nixlore.dev>
References: <176287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176287/commits/49c3be008656a2c2414d97b491eab5fa026d47a2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/softlayer-zeep/default.nix | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/softlayer-zeep/default.nix

diff --git a/pkgs/development/python-modules/softlayer-zeep/default.nix b/pkgs/development/python-modules/softlayer-zeep/default.nix
new file mode 100644
index 000000000000..f535a9daea54
--- /dev/null
+++ b/pkgs/development/python-modules/softlayer-zeep/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, attrs
+, cached-property
+, isodate
+, lxml
+, platformdirs
+, requests
+, requests-toolbelt
+, requests-file
+, pytz
+, freezegun
+, pretend
+, pytest-httpx
+, pytest-asyncio
+, pytestCheckHook
+, requests-mock
+}:
+
+buildPythonPackage rec {
+  pname = "softlayer-zeep";
+  version = "5.0.0";
+
+  disabled = pythonOlder "3.6";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "ff690c115eecaececa437bfe81430e9fdb49690e6465397c9dc77eb56b681e23";
+  };
+
+  propagatedBuildInputs = [
+    attrs
+    cached-property
+    isodate
+    lxml
+    platformdirs
+    requests
+    requests-toolbelt
+    requests-file
+    pytz
+  ];
+
+  checkInputs = [
+    freezegun
+    pretend
+    pytest-httpx
+    pytest-asyncio
+    pytestCheckHook
+    requests-mock
+  ];
+
+  preCheck = ''
+    export HOME=$TEMP
+  '';
+
+  pythonImportsCheck = [ "zeep" ];
+
+  meta = {
+    description = "A modern/fast Python SOAP client based on lxml / requests";
+    homepage = "https://github.com/softlayer/softlayer-zeep";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7af22b38463..41cc2793abce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9789,6 +9789,8 @@ in {
 
   softlayer = callPackage ../development/python-modules/softlayer { };
 
+  softlayer-zeep = callPackage ../development/python-modules/softlayer-zeep { };
+
   solaredge = callPackage ../development/python-modules/solaredge { };
 
   solax = callPackage ../development/python-modules/solax { };
