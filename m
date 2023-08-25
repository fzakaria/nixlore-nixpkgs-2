From: "Hans Baier" <hansfbaier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.fasm: init at 0.0.2.post100
Date: Fri, 25 Aug 2023 09:00:08 +0000
Message-ID: <251333.patch.46979f197bd8@nixpkgs.nixlore.dev>
In-Reply-To: <251333@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333/commits/46979f197bd8e55f8f8852b82f9545aa47ae0014
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fasm/default.nix            | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/fasm/default.nix

diff --git a/pkgs/development/python-modules/fasm/default.nix b/pkgs/development/python-modules/fasm/default.nix
new file mode 100644
index 0000000000000..9c49a2f45e567
--- /dev/null
+++ b/pkgs/development/python-modules/fasm/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "fasm";
+  version = "0.0.2.post100";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "3b840a6b1184b5f1568635b1adab28147947522707d41ceba02d5ed0a0877279";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/chipsalliance/fasm/";
+    description = "FPGA Assembly (FASM) Parser and Generator ";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hansfbaier ];
+  };
+}
