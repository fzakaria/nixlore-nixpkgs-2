From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] add aiopath
Date: Fri, 03 Sep 2021 02:12:41 +0000
Message-ID: <136540.patch.5016a569164b@nixpkgs.nixlore.dev>
In-Reply-To: <136540@nixpkgs.nixlore.dev>
References: <136540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136540/commits/5016a569164b1654b185534446272973b0fb2c96
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiopath/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiopath/default.nix

diff --git a/pkgs/development/python-modules/aiopath/default.nix b/pkgs/development/python-modules/aiopath/default.nix
new file mode 100644
index 000000000000..baa23207c19b
--- /dev/null
+++ b/pkgs/development/python-modules/aiopath/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchPypi, buildPythonPackage, aiofile, anyio, typing-extensions }:
+
+buildPythonPackage rec {
+  pname = "aiopath";
+  version = "0.5.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0r0xnba1vz3iyrqkhkrckkrphnzblvsms9pvk8krm2q9vl0r8byy";
+  };
+
+  propagatedBuildInputs = [
+    aiofile
+    anyio
+    typing-extensions
+  ];
+
+  # no tests available
+  #doCheck = false;
+  #pythonImportsCheck = [ "pychromecast" ];
+
+  meta = with lib; {
+    description = "Async pathlib for Python";
+    homepage    = "https://github.com/alexdelorenzo/aiopath";
+    license     = licenses.lgpl3Only;
+    maintainers = with maintainers; [ tomfitzhenry ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4d28090fa90..615a30db584c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -339,6 +339,8 @@ in {
 
   aionotion = callPackage ../development/python-modules/aionotion { };
 
+  aiopath = callPackage ../development/python-modules/aiopath { };
+
   aiopg = callPackage ../development/python-modules/aiopg { };
 
   aioprocessing = callPackage ../development/python-modules/aioprocessing { };
