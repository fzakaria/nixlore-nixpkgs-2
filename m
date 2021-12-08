From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nfstream: init at 6.3.5
Date: Wed, 08 Dec 2021 11:22:57 +0000
Message-ID: <149603.patch.4151fe09dbb8@nixpkgs.nixlore.dev>
In-Reply-To: <149603@nixpkgs.nixlore.dev>
References: <149603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149603/commits/4151fe09dbb853b572c8cc98970d71a67eda0d27
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nfstream/default.nix       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/nfstream/default.nix

diff --git a/pkgs/development/python-modules/nfstream/default.nix b/pkgs/development/python-modules/nfstream/default.nix
new file mode 100644
index 000000000000..6faba75f3c3c
--- /dev/null
+++ b/pkgs/development/python-modules/nfstream/default.nix
@@ -0,0 +1,35 @@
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
+buildPythonApplication rec {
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
+
