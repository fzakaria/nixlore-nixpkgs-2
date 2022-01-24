From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.giving: init at 0.3.6
Date: Mon, 24 Jan 2022 20:32:57 +0000
Message-ID: <156598.patch.d6e46fcb2ea1@nixpkgs.nixlore.dev>
In-Reply-To: <156598@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598/commits/d6e46fcb2ea18b932c97c5e0efdbc67763b1d121
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giving/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/giving/default.nix

diff --git a/pkgs/development/python-modules/giving/default.nix b/pkgs/development/python-modules/giving/default.nix
new file mode 100644
index 000000000000..2e21360bea8f
--- /dev/null
+++ b/pkgs/development/python-modules/giving/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+, rx
+, varname
+}:
+
+buildPythonPackage rec {
+  pname = "giving";
+  version = "0.3.6";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-LdH5zrkrN4LHGGoiYPx64CL/LIk/Cnh7a6vrEYf3Ubw=";
+  };
+
+  buildInputs = [ poetry-core ];
+  propagatedBuildInputs = [ rx varname ];
+
+  pythonImportsCheck = [ "giving" ];
+
+  meta = with lib; {
+    description = "Reactive logging";
+    homepage = "https://github.com/breuleux/giving";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0cc47eea822..3384b2d74cba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3285,6 +3285,8 @@ in {
 
   glymur = callPackage ../development/python-modules/glymur { };
 
+  giving = callPackage ../development/python-modules/giving { };
+
   gmpy2 = callPackage ../development/python-modules/gmpy2 { };
 
   gmpy = callPackage ../development/python-modules/gmpy { };
