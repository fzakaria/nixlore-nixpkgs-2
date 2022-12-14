From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.port-for: init at 0.6.2
Date: Wed, 14 Dec 2022 12:29:04 +0000
Message-ID: <206074.patch.b51fce062eba@nixpkgs.nixlore.dev>
In-Reply-To: <206074@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074/commits/b51fce062eba4486848e0e2680ba3eee7fc2b486
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/port-for/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/port-for/default.nix

diff --git a/pkgs/development/python-modules/port-for/default.nix b/pkgs/development/python-modules/port-for/default.nix
new file mode 100644
index 000000000000..7e12bd63fea6
--- /dev/null
+++ b/pkgs/development/python-modules/port-for/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pytest-cov,
+}:
+buildPythonPackage rec {
+  pname = "port-for";
+  version = "0.6.2";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "kmike";
+    repo = "port-for";
+    rev = "v${version}";
+    hash = "sha256-1+wP7KHcfQOvOYdn9WaugVNthoDcSsUKKT+84vpG+/k=";
+  };
+
+  nativeBuildInputs = [setuptools];
+
+  checkInputs = [pytestCheckHook pytest-cov];
+
+  pythonImportsCheck = ["port_for"];
+
+  meta = with lib; {
+    description = "Utility that helps with local TCP ports management";
+    homepage = https://github.com/kmike/port-for/;
+    license = licenses.mit;
+    maintainers = [maintainers.apeschar];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 511fea250077..408d38e00588 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7292,6 +7292,8 @@ self: super: with self; {
 
   portend = callPackage ../development/python-modules/portend { };
 
+  port-for = callPackage ../development/python-modules/port-for { };
+
   portpicker = callPackage ../development/python-modules/portpicker { };
 
   posix_ipc = callPackage ../development/python-modules/posix_ipc { };
