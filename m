From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.boddle: init at 0.2.9
Date: Tue, 03 Jan 2023 18:17:56 +0000
Message-ID: <208906.patch.124c83d5b3e8@nixpkgs.nixlore.dev>
In-Reply-To: <208906@nixpkgs.nixlore.dev>
References: <208906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208906/commits/124c83d5b3e838f7fa75bcc3bbb99071b6267631
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/boddle/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/boddle/default.nix

diff --git a/pkgs/development/python-modules/boddle/default.nix b/pkgs/development/python-modules/boddle/default.nix
new file mode 100644
index 000000000000..2d31e2b933f4
--- /dev/null
+++ b/pkgs/development/python-modules/boddle/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, bottle
+}:
+
+buildPythonPackage rec {
+  pname = "boddle";
+  version = "0.2.9";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "keredson";
+    repo = pname;
+
+    # upstream doesn't tag releases
+    # https://github.com/keredson/boddle/issues/14
+    rev = "74413e4c5b39a37ea1694fab07b459ccd2998390";
+    hash = "sha256-iyxgdUM3NEbDaRd8ogCsxyNPF0nMuIV2S4FiFAZJXrY=";
+  };
+
+  propagatedBuildInputs = [ bottle ];
+
+  pythonImportsCheck = [
+    "boddle"
+  ];
+
+  meta = with lib; {
+    description = "Unit testing tool for Python's bottle library";
+    homepage = "https://github.com/keredson/boddle";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8c5b329e45f..52de3d922e1d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1344,6 +1344,8 @@ self: super: with self; {
 
   bme680 = callPackage ../development/python-modules/bme680 { };
 
+  boddle = callPackage ../development/python-modules/boddle { };
+
   bokeh = callPackage ../development/python-modules/bokeh { };
 
   boltons = callPackage ../development/python-modules/boltons { };
