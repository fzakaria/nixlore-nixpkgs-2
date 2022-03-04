From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfstream: init at 6.3.5
Date: Fri, 04 Mar 2022 10:03:09 +0000
Message-ID: <162743.patch.8fe8abe874f4@nixpkgs.nixlore.dev>
In-Reply-To: <162743@nixpkgs.nixlore.dev>
References: <162743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162743/commits/8fe8abe874f412cff709c8b38f17ffb1bc2dcca4
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nfstream/default.nix       | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/nfstream/default.nix

diff --git a/pkgs/development/python-modules/nfstream/default.nix b/pkgs/development/python-modules/nfstream/default.nix
new file mode 100644
index 000000000000..a3308e376ebf
--- /dev/null
+++ b/pkgs/development/python-modules/nfstream/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, buildPythonApplication
+, psutil
+, numpy
+, dpkt
+, cffi
+, pandas
+}:
+
+buildPythonPackage rec {
+  pname = "nfstream";
+  version = "6.3.5";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version;
+    format = "wheel";
+    sha256 = "1wqcz4vavay56gf8nn55s67wp61rmyw8s1mzki3b3zbbzwl1zbvy";
+    abi = "cp39";
+    python = "cp39";
+    platform = "manylinux1_x86_64";
+  };
+
+  propagatedBuildInputs = [ psutil numpy dpkt cffi pandas ];
+
+  meta = with lib; {
+    description = "Python Framework for network data analytics";
+    homepage = "https://github.com/nfstream/nfstream";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ heph2 ];
+  };
+}
