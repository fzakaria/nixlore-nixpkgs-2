From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.keba-kecontact: init at 3.0.3
Date: Sat, 29 Apr 2023 20:04:45 +0000
Message-ID: <228981.patch.46d2eeb21ac0@nixpkgs.nixlore.dev>
In-Reply-To: <228981@nixpkgs.nixlore.dev>
References: <228981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228981/commits/46d2eeb21ac0e606551a7c696b3e4f4320407284
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keba-kecontact/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/keba-kecontact/default.nix

diff --git a/pkgs/development/python-modules/keba-kecontact/default.nix b/pkgs/development/python-modules/keba-kecontact/default.nix
new file mode 100644
index 000000000000..33ece1b408cd
--- /dev/null
+++ b/pkgs/development/python-modules/keba-kecontact/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, asyncio-dgram
+, buildPythonPackage
+, fetchFromGitHub
+, netifaces
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "keba-kecontact";
+  version = "3.0.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "dannerph";
+    repo = "keba-kecontact";
+    rev = "refs/tags/${version}";
+    hash = "sha256-gR1ut2IjrU/JMy8/ZFv0jQTB6c3A/tZqtXMpQsapuj0=";
+  };
+
+  propagatedBuildInputs = [
+    asyncio-dgram
+    netifaces
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "keba_kecontact"
+  ];
+
+  meta = with lib; {
+    description = "Python library for controlling KEBA charging stations";
+    homepage = "https://github.com/dannerph/keba-kecontact";
+    changelog = "https://github.com/dannerph/keba-kecontact/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e70923300428..2b8d97c98ba9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5279,6 +5279,8 @@ self: super: with self; {
 
   kconfiglib = callPackage ../development/python-modules/kconfiglib { };
 
+  keba-kecontact = callPackage ../development/python-modules/keba-kecontact { };
+
   keep = callPackage ../development/python-modules/keep { };
 
   keepalive = callPackage ../development/python-modules/keepalive { };
