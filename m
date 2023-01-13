From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.bc-jsonpath-ng: init at 1.5.8
Date: Fri, 13 Jan 2023 11:08:47 +0000
Message-ID: <210516.patch.e25962bf4f0d@nixpkgs.nixlore.dev>
In-Reply-To: <210516@nixpkgs.nixlore.dev>
References: <210516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210516/commits/e25962bf4f0d50b6230bc944ecf196a990a2017b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bc-jsonpath-ng/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/bc-jsonpath-ng/default.nix

diff --git a/pkgs/development/python-modules/bc-jsonpath-ng/default.nix b/pkgs/development/python-modules/bc-jsonpath-ng/default.nix
new file mode 100644
index 000000000000..4b5724a4e6ff
--- /dev/null
+++ b/pkgs/development/python-modules/bc-jsonpath-ng/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, ply
+, decorator
+, pytestCheckHook
+, oslotest
+}:
+
+buildPythonPackage rec {
+  pname = "bc-jsonpath-ng";
+  version = "1.5.8";
+
+  src = fetchFromGitHub {
+    owner = "bridgecrewio";
+    repo = "jsonpath-ng";
+    rev = "refs/tags/${version}";
+    hash = "sha256-sS7Y46sMX+imemNdoZUkVPp1llZTQrOkNjMdCxW0wiI=";
+  };
+
+  propagatedBuildInputs = [
+    decorator
+    ply
+  ];
+
+  checkInputs = [
+    oslotest
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Implementation of JSONPath for Python";
+    homepage = "https://github.com/bridgecrewio/jsonpath-ng";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc06960849da..b6bb0f8028e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1175,6 +1175,8 @@ self: super: with self; {
 
   bc-detect-secrets = callPackage ../development/python-modules/bc-detect-secrets { };
 
+  bc-jsonpath-ng = callPackage ../development/python-modules/bc-jsonpath-ng { };
+
   bc-python-hcl2 = callPackage ../development/python-modules/bc-python-hcl2 { };
 
   bcdoc = callPackage ../development/python-modules/bcdoc { };
