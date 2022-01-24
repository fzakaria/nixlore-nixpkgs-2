From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.codefind: init at 0.1.3
Date: Mon, 24 Jan 2022 20:32:53 +0000
Message-ID: <156598.patch.55591f4b1413@nixpkgs.nixlore.dev>
In-Reply-To: <156598@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598/commits/55591f4b1413ee07e7a7506443d84b954405f2c8
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/codefind/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/codefind/default.nix

diff --git a/pkgs/development/python-modules/codefind/default.nix b/pkgs/development/python-modules/codefind/default.nix
new file mode 100644
index 000000000000..5ef1245c7110
--- /dev/null
+++ b/pkgs/development/python-modules/codefind/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+}:
+
+buildPythonPackage rec {
+  pname = "codefind";
+  version = "0.1.3";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-VmcFA2G/YBolMDGyQ30Wt9gssPoOdW2T5UjHs1zm+RA=";
+  };
+
+  buildInputs = [ poetry-core ];
+
+  pythonImportsCheck = [ "codefind" ];
+
+  meta = with lib; {
+    description = "Find code objects and their referents";
+    homepage = "https://github.com/breuleux/codefind";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 023c45639def..7d06260a4467 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1713,6 +1713,8 @@ in {
 
   coapthon3 = callPackage ../development/python-modules/coapthon3 { };
 
+  codefind = callPackage ../development/python-modules/codefind { };
+
   coconut = callPackage ../development/python-modules/coconut { };
 
   cocotb = callPackage ../development/python-modules/cocotb { };
