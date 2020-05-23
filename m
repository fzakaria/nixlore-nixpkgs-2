From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.zigpy: init at 0.20.4
Date: Sat, 23 May 2020 20:46:47 +0000
Message-ID: <88715.patch.30b60d33f04f@nixpkgs.nixlore.dev>
In-Reply-To: <88715@nixpkgs.nixlore.dev>
References: <88715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88715/commits/30b60d33f04f4e44bde961742f204d73b7c76f48
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy/default.nix          | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/zigpy/default.nix

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
new file mode 100644
index 000000000000..bf7061c0cf58
--- /dev/null
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, aiohttp, crccheck, pycryptodome, voluptuous }:
+
+let
+  pname = "zigpy";
+  version = "0.20.4";
+
+in buildPythonPackage {
+  inherit pname version;
+
+  buildInputs = [ aiohttp crccheck pycryptodome voluptuous ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1idzcsksi1lsy3rn5bbrblipi3sx9zyima3qrh975yvb4wx0vkjv";
+  };
+
+  doCheck = false; # Tries to do requests to remote locations
+
+  meta = with stdenv.lib; {
+    description = "Library implementing a ZigBee stack";
+    homepage = "https://github.com/zigpy/zigpy";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ etu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index beea83a5cf9a..eee493409f2e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2590,6 +2590,8 @@ in {
 
   zict = callPackage ../development/python-modules/zict { };
 
+  zigpy = callPackage ../development/python-modules/zigpy { };
+
   zigpy-deconz = callPackage ../development/python-modules/zigpy-deconz { };
 
   zigpy-homeassistant = callPackage ../development/python-modules/zigpy-homeassistant { };
