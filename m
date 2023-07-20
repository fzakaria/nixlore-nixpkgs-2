From: "emattiza" <emattiza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.asgi-lifespan: init at 2.1.0
Date: Thu, 20 Jul 2023 12:59:19 +0000
Message-ID: <244489.patch.ec1a3c0d5f6a@nixpkgs.nixlore.dev>
In-Reply-To: <244489@nixpkgs.nixlore.dev>
References: <244489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244489/commits/ec1a3c0d5f6a135b4bb9bcf6df49e2aed72a7ab0
X-GitHub-Login: emattiza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asgi-lifespan/default.nix  | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/asgi-lifespan/default.nix

diff --git a/pkgs/development/python-modules/asgi-lifespan/default.nix b/pkgs/development/python-modules/asgi-lifespan/default.nix
new file mode 100644
index 000000000000..d2cf03e5232a
--- /dev/null
+++ b/pkgs/development/python-modules/asgi-lifespan/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  pytestCheckHook,
+  nix-update-script,
+  starlette,
+  httpx,
+  pytest-asyncio,
+  pytest-trio,
+  pytest-cov,
+}:
+buildPythonPackage rec {
+  version = "2.1.0";
+  pname = "asgi-lifespan";
+  disabled = pythonOlder "3.7";
+
+  # PyPI tarball doesn't include tests directory
+  src = fetchFromGitHub {
+    owner = "florimondmanca";
+    repo = "asgi-lifespan";
+    rev = version;
+    hash = "sha256-Jgmd/4c1lxHM/qi3MJNN1aSSUJrI7CRNwwHrFwwcCkc=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    httpx
+    pytest-cov
+    pytest-asyncio
+    pytest-trio
+    starlette
+  ];
+
+  pytestFlagsArray = [
+    "tests/"
+    "--no-cov"
+  ];
+
+  pythonImportsCheck = ["asgi_lifespan"];
+
+  passthru.updateScript = nix-update-script {};
+
+  meta = with lib; {
+    description = "Programmatic startup/shutdown of ASGI apps";
+    license = licenses.mit;
+    homepage = "https://github.com/florimondmanca/asgi-lifespan";
+    maintainers = with maintainers; [emattiza];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d45154cbc8ea..b3848dd96bbc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -672,6 +672,8 @@ self: super: with self; {
 
   asgi-csrf = callPackage ../development/python-modules/asgi-csrf { };
 
+  asgi-lifespan = callPackage ../development/python-modules/asgi-lifespan {};
+
   asgineer = callPackage ../development/python-modules/asgineer { };
 
   asgiref = callPackage ../development/python-modules/asgiref { };
