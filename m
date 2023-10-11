From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.asgi-lifespan: init at 2.1.0
Date: Wed, 11 Oct 2023 18:01:10 +0000
Message-ID: <260496.patch.fa9e0ddcd161@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496/commits/fa9e0ddcd1618fb40ccde0d34380b8cfb93e7c56
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asgi-lifespan/default.nix  | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/asgi-lifespan/default.nix

diff --git a/pkgs/development/python-modules/asgi-lifespan/default.nix b/pkgs/development/python-modules/asgi-lifespan/default.nix
new file mode 100644
index 000000000000..54e5fe2721fd
--- /dev/null
+++ b/pkgs/development/python-modules/asgi-lifespan/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+# build-system
+, setuptools-scm
+
+# dependencies
+, pytest
+, starlette
+, sniffio
+, setuptools
+
+# tests
+, trio
+ }:
+
+buildPythonPackage rec {
+  pname = "asgi-lifespan";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Xi7/rwv+OYKc8tZOfsxHx9htZ2plmfevujeMMfXjowg=";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+    sniffio
+  ];
+
+  propagatedBuildInputs = [
+    setuptools
+    starlette
+    sniffio
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    trio
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "asgi_lifespan" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/florimondmanca/asgi-lifespan/releases/tag/${version}";
+    description = "Programmatically send startup/shutdown lifespan events into ASGI applications";
+    homepage = "https://github.com/florimondmanca/asgi-lifespan/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nviets ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35c07c5c5a50..804bb711b449 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -756,6 +756,8 @@ self: super: with self; {
 
   asgi-csrf = callPackage ../development/python-modules/asgi-csrf { };
 
+  asgi-lifespan = callPackage ../development/python-modules/asgi-lifespan{ };
+
   asgi-logger = callPackage ../development/python-modules/asgi-logger { };
 
   asgineer = callPackage ../development/python-modules/asgineer { };
