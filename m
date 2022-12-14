From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.mirakuru: init at 2.4.2
Date: Wed, 14 Dec 2022 12:29:05 +0000
Message-ID: <206074.patch.8f211dba42a9@nixpkgs.nixlore.dev>
In-Reply-To: <206074@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074/commits/8f211dba42a9600619300ff55e5ca886a8d17bd0
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mirakuru/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/mirakuru/default.nix

diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
new file mode 100644
index 000000000000..5c98beafd397
--- /dev/null
+++ b/pkgs/development/python-modules/mirakuru/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  psutil,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pytest-cov,
+  netcat,
+  procps,
+  python-daemon,
+}:
+buildPythonPackage rec {
+  pname = "mirakuru";
+  version = "2.4.2";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "ClearcodeHQ";
+    repo = "mirakuru";
+    rev = "v${version}";
+    hash = "sha256-0z7Qq0BQV7criQqqK0I9/Rm0u1qa1EQJ+06+oXAl+M0=";
+  };
+
+  nativeBuildInputs = [setuptools];
+
+  propagatedBuildInputs = [psutil];
+
+  checkInputs = [pytestCheckHook pytest-cov python-daemon netcat procps];
+
+  pythonImportsCheck = ["mirakuru"];
+
+  meta = with lib; {
+    description = "Process executor (not only) for tests";
+    homepage = https://github.com/ClearcodeHQ/mirakuru;
+    license = licenses.lgpl3Only;
+    maintainers = [maintainers.apeschar];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 408d38e00588..7c200eff4a67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5787,6 +5787,8 @@ self: super: with self; {
     inherit (pkgs.darwin) cctools;
   };
 
+  mirakuru = callPackage ../development/python-modules/mirakuru { };
+
   misaka = callPackage ../development/python-modules/misaka { };
 
   misoc = callPackage ../development/python-modules/misoc { };
