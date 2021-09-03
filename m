From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] add aiofile
Date: Fri, 03 Sep 2021 02:12:40 +0000
Message-ID: <136540.patch.89ea1e93232a@nixpkgs.nixlore.dev>
In-Reply-To: <136540@nixpkgs.nixlore.dev>
References: <136540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136540/commits/89ea1e93232a48398047a5d2a006a92212cc3b8b
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiofile/default.nix        | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiofile/default.nix

diff --git a/pkgs/development/python-modules/aiofile/default.nix b/pkgs/development/python-modules/aiofile/default.nix
new file mode 100644
index 000000000000..c7ca4f073a5a
--- /dev/null
+++ b/pkgs/development/python-modules/aiofile/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchPypi, buildPythonPackage, caio }:
+
+buildPythonPackage rec {
+  pname = "aiofile";
+  version = "3.7.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1hcjgx8bxhkc30i45w8qsbyp2pqzqsmci3aa69xf3fp3zjw3i3q6";
+  };
+
+  propagatedBuildInputs = [
+    caio
+  ];
+
+  # no tests available
+  #doCheck = false;
+  #pythonImportsCheck = [ "pychromecast" ];
+
+  meta = with lib; {
+    description = "Real asynchronous file operations with asyncio support.";
+    homepage    = "https://github.com/mosquito/aiofile";
+    license     = licenses.asl20;
+    maintainers = with maintainers; [ tomfitzhenry ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1dff805c2981..e4d28090fa90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -271,6 +271,8 @@ in {
 
   aioextensions = callPackage ../development/python-modules/aioextensions { };
 
+  aiofile = callPackage ../development/python-modules/aiofile { };
+  
   aiofiles = callPackage ../development/python-modules/aiofiles { };
 
   aioflo = callPackage ../development/python-modules/aioflo { };
