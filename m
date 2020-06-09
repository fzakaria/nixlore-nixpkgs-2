From: "cap" <cap@libre.community>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pypdftk: init at 0.4
Date: Tue, 09 Jun 2020 16:06:01 +0000
Message-ID: <89941.patch.995722621a3a@nixpkgs.nixlore.dev>
In-Reply-To: <89941@nixpkgs.nixlore.dev>
References: <89941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89941/commits/995722621a3a227a4db10df5521d001beb251280
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypdftk/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypdftk/default.nix

diff --git a/pkgs/development/python-modules/pypdftk/default.nix b/pkgs/development/python-modules/pypdftk/default.nix
new file mode 100644
index 000000000000..b23eef57d301
--- /dev/null
+++ b/pkgs/development/python-modules/pypdftk/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+#, glibcLocales
+, python
+, pdftk
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname = "pypdftk";
+  version = "0.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0kl1kyqi5d8lwzlbv8430qvzz4q2jg8nv5sakd1i1qmnkn61g5n5";
+  };
+
+  #LC_ALL = "en_US.UTF-8";
+  #buildInputs = [ glibcLocales ];
+
+  checkPhase = ''
+    ${python.interpreter} test.py
+  '';
+
+  # Tests broken on Python 3.x
+  doCheck = !(isPy3k);
+
+  meta = with stdenv.lib; {
+    description = "Python wrapper for PDFTK";
+    homepage = "https://github.com/revolunet/pypdftk";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ cap ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a376a5abcbb..325abe046332 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5446,6 +5446,10 @@ in {
 
   pypdf2 = callPackage ../development/python-modules/pypdf2 { };
 
+  pypdftk = callPackage ../development/python-modules/pypdftk {
+    inherit (pkgs) pdftk;
+  };
+
   pyopengl = callPackage ../development/python-modules/pyopengl { };
 
   pyopenssl = callPackage ../development/python-modules/pyopenssl { };
