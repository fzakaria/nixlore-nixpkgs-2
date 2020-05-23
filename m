From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.bellows: init at 0.7.0
Date: Sat, 23 May 2020 20:46:48 +0000
Message-ID: <88715.patch.791c0842416b@nixpkgs.nixlore.dev>
In-Reply-To: <88715@nixpkgs.nixlore.dev>
References: <88715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88715/commits/791c0842416b92f0c1d8b27576ac3c88950d9e83
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bellows/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/bellows/default.nix

diff --git a/pkgs/development/python-modules/bellows/default.nix b/pkgs/development/python-modules/bellows/default.nix
new file mode 100644
index 000000000000..39acf154a31f
--- /dev/null
+++ b/pkgs/development/python-modules/bellows/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, click-log, pyserial-asyncio, pure-pcapy3, zigpy, pyserial, pycryptodome
+, voluptuous, aiohttp, crccheck }:
+
+let
+  pname = "bellows";
+  version = "0.7.0";
+
+in buildPythonPackage rec {
+  inherit pname version;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "13590qafj7286nyjmki3rim07s64ccf90ag97cynwhxf8xxq8bkm";
+  };
+
+  buildInputs = [
+    click-log pyserial-asyncio pure-pcapy3 zigpy pyserial pycryptodome
+    voluptuous aiohttp crccheck
+  ];
+
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace "click-log==0.2.0" "click-log>=0.2.0"
+  '';
+
+  doCheck = false; # Tries to do requests to remote locations
+
+  meta = with stdenv.lib; {
+    description = "A Python 3 project to implement EZSP for EmberZNet devices";
+    homepage = "https://github.com/zigpy/bellows";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ etu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eee493409f2e..7199b52f7d8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7213,6 +7213,8 @@ in {
 
   behave = callPackage ../development/python-modules/behave { };
 
+  bellows = callPackage ../development/python-modules/bellows { };
+
   pyhamcrest = callPackage ../development/python-modules/pyhamcrest { };
 
   pyhaversion = callPackage ../development/python-modules/pyhaversion { };
