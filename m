From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pypykatz: init at 0.3.15
Date: Mon, 11 Jan 2021 08:06:46 +0000
Message-ID: <109005.patch.16b09e898b2e@nixpkgs.nixlore.dev>
In-Reply-To: <109005@nixpkgs.nixlore.dev>
References: <109005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109005/commits/16b09e898b2e92a0537f43f5dd22e6ada74d0211
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypykatz/default.nix       | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypykatz/default.nix

diff --git a/pkgs/development/python-modules/pypykatz/default.nix b/pkgs/development/python-modules/pypykatz/default.nix
new file mode 100644
index 000000000000..2e5f19e1d12d
--- /dev/null
+++ b/pkgs/development/python-modules/pypykatz/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, aiowinreg
+, buildPythonPackage
+, fetchFromGitHub
+, minidump
+, minikerberos
+, msldap
+, winsspi
+}:
+
+buildPythonPackage rec {
+  pname = "pypykatz";
+  version = "0.3.15";
+
+  src = fetchFromGitHub {
+    owner = "skelsec";
+    repo = pname;
+    rev = version;
+    sha256 = "0bx2jdcfr1pdy3jgzg8fr5id9ffl2m1nc81dqhcplxdj8p214yri";
+  };
+
+  propagatedBuildInputs = [
+    aiowinreg
+    minikerberos
+    msldap
+    winsspi
+    minidump
+  ];
+
+  # Project doesn't have tests
+  doCheck = false;
+  pythonImportsCheck = [ "pypykatz" ];
+
+  meta = with lib; {
+    description = "Mimikatz implementation in Python";
+    homepage = "https://github.com/skelsec/pypykatz";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
