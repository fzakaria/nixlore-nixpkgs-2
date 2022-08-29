From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boddle: init at 0.2.9
Date: Mon, 29 Aug 2022 17:28:24 +0000
Message-ID: <188832.patch.61cf07df64fd@nixpkgs.nixlore.dev>
In-Reply-To: <188832@nixpkgs.nixlore.dev>
References: <188832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188832/commits/61cf07df64fd800cf52efb6a402016e066f4a29a
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/boddle/default.nix         | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/boddle/default.nix

diff --git a/pkgs/development/python-modules/boddle/default.nix b/pkgs/development/python-modules/boddle/default.nix
new file mode 100644
index 000000000000..30a874ad344a
--- /dev/null
+++ b/pkgs/development/python-modules/boddle/default.nix
@@ -0,0 +1,32 @@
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
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "keredson";
+    repo = pname;
+    rev = "74413e4c5b39a37ea1694fab07b459ccd2998390";
+    sha256 = "sha256-iyxgdUM3NEbDaRd8ogCsxyNPF0nMuIV2S4FiFAZJXrY=";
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
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94212aa73570..08bd66997e96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1420,6 +1420,8 @@ in {
 
   bme680 = callPackage ../development/python-modules/bme680 { };
 
+  boddle = callPackage ../development/python-modules/boddle { };
+
   bokeh = callPackage ../development/python-modules/bokeh { };
 
   boltons = callPackage ../development/python-modules/boltons { };
