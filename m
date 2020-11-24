From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.cashaddress-regtest: init at 1.1.0
Date: Tue, 24 Nov 2020 07:55:22 +0000
Message-ID: <104748.patch.8f9c243cdf65@nixpkgs.nixlore.dev>
In-Reply-To: <104748@nixpkgs.nixlore.dev>
References: <104748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104748/commits/8f9c243cdf65bf1d6902c59a7d84ff1ac56695a0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cashaddress-regtest/default.nix           | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/cashaddress-regtest/default.nix

diff --git a/pkgs/development/python-modules/cashaddress-regtest/default.nix b/pkgs/development/python-modules/cashaddress-regtest/default.nix
new file mode 100644
index 000000000000..60013c3c811d
--- /dev/null
+++ b/pkgs/development/python-modules/cashaddress-regtest/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, buildPythonPackage, pytestCheckHook }:
+
+buildPythonPackage rec {
+  pname = "cashaddress-regtest";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nicolaiskye";
+    repo = "cashaddress-regtest";
+    rev = version;
+    sha256 = "1z4iq60n685z5bfksl8lvcqawhxh8dz8rqqf933cq3mj8zk98jpz";
+  };
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Tool for converting bitcoin cash legacy addresses";
+    homepage = "https://github.com/nicolaiskye/cashaddress-regtest";
+    license = licenses.mit;
+    maintainers = with maintainers; [ siraben ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 975b8d658d95..ff72b66c1d7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1082,6 +1082,8 @@ in {
 
   case = callPackage ../development/python-modules/case { };
 
+  cashaddress-regtest = callPackage ../development/python-modules/cashaddress-regtest { };
+
   cassandra-driver = callPackage ../development/python-modules/cassandra-driver { };
 
   casttube = callPackage ../development/python-modules/casttube { };
