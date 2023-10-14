From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] fastapi-events
Date: Sat, 14 Oct 2023 00:13:51 +0000
Message-ID: <260968.patch.7693d0c6a766@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/7693d0c6a766b026c0fdc5aee2b8d8d554317450
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastapi-events/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-events/default.nix

diff --git a/pkgs/development/python-modules/fastapi-events/default.nix b/pkgs/development/python-modules/fastapi-events/default.nix
new file mode 100644
index 000000000000..27d4bf6b1bde
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-events/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "fastapi-events";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "melvinkcx";
+    repo = "fastapi-events";
+    rev = "v${version}";
+    hash = "sha256-dfLZDacu5jb2HcfI1Y2/xCDr1kTM6E5xlHAPratD+Yw=";
+  };
+
+  doCheck = false;
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "fastapi_events" ];
+
+  meta = with lib; {
+    description = "Asynchronous event dispatching/handling library for FastAPI and Starlette";
+    homepage = "https://github.com/melvinkcx/fastapi-events";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 019720f6478e..9d13a5a6648e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3827,6 +3827,8 @@ self: super: with self; {
 
   fastapi-mail = callPackage ../development/python-modules/fastapi-mail { };
 
+  fastapi-events = callPackage ../development/python-modules/fastapi-events { };
+
   fastavro = callPackage ../development/python-modules/fastavro { };
 
   fastbencode = callPackage ../development/python-modules/fastbencode { };
