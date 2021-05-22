From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.pyroute2-nslink: init at 0.6.1
Date: Sat, 22 May 2021 22:33:55 +0000
Message-ID: <124079.patch.3212db058d56@nixpkgs.nixlore.dev>
In-Reply-To: <124079@nixpkgs.nixlore.dev>
References: <124079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124079/commits/3212db058d568ce295ed60d173a402688a315e50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyroute2-nslink/default.nix               | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyroute2-nslink/default.nix

diff --git a/pkgs/development/python-modules/pyroute2-nslink/default.nix b/pkgs/development/python-modules/pyroute2-nslink/default.nix
new file mode 100644
index 000000000000..e1076c1d0a05
--- /dev/null
+++ b/pkgs/development/python-modules/pyroute2-nslink/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyroute2-core
+}:
+
+buildPythonPackage rec {
+  pname = "pyroute2-nslink";
+  version = "0.6.1";
+
+  src = fetchPypi {
+    pname = "pyroute2.nslink";
+    inherit version;
+    sha256 = "0hjdi863imppirjrwr87xk2mfbw2djcsh7x94cq4xwps7bxmmkwk";
+  };
+
+  propagatedBuildInputs = [
+    pyroute2-core
+  ];
+
+  # pyroute2 sub-modules have no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pr2modules.nslink"
+  ];
+
+  meta = with lib; {
+    description = "Nslink module for pyroute2";
+    homepage = "https://github.com/svinota/pyroute2";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01b036c34f80..c6c9c86eb676 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6172,6 +6172,8 @@ in {
 
   pyroute2-nftables = callPackage ../development/python-modules/pyroute2-nftables { };
 
+  pyroute2-nslink = callPackage ../development/python-modules/pyroute2-nslink { };
+
   pyroute2-protocols = callPackage ../development/python-modules/pyroute2-protocols { };
 
   pyrr = callPackage ../development/python-modules/pyrr { };
