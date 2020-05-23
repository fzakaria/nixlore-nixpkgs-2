From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.zigpy-xbee: init at 0.12.1
Date: Sat, 23 May 2020 20:46:50 +0000
Message-ID: <88715.patch.02998d16b044@nixpkgs.nixlore.dev>
In-Reply-To: <88715@nixpkgs.nixlore.dev>
References: <88715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88715/commits/02998d16b044d0b27f3c5ee49b9a37563a5a9736
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy-xbee/default.nix     | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/zigpy-xbee/default.nix

diff --git a/pkgs/development/python-modules/zigpy-xbee/default.nix b/pkgs/development/python-modules/zigpy-xbee/default.nix
new file mode 100644
index 000000000000..b281ef40ede0
--- /dev/null
+++ b/pkgs/development/python-modules/zigpy-xbee/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, pyserial-asyncio, zigpy, pyserial, pycryptodome, voluptuous, aiohttp, crccheck }:
+
+let
+  pname = "zigpy-xbee";
+  version = "0.12.1";
+
+in buildPythonPackage {
+  inherit pname version;
+
+  buildInputs = [ pyserial-asyncio zigpy pyserial pycryptodome voluptuous aiohttp crccheck ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "09488hl27qjv8shw38iiyzvzwcjkc0k4n00l2bfn1ac443xzw0vh";
+  };
+
+  doCheck = false; # Tries to do requests to remote locations
+
+  meta = with stdenv.lib; {
+    description = "A library which communicates with XBee radios for zigpy";
+    homepage = "http://github.com/zigpy/zigpy-xbee";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ etu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52e36fd54e98..6ccd910897cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2598,6 +2598,8 @@ in {
 
   zigpy-homeassistant = callPackage ../development/python-modules/zigpy-homeassistant { };
 
+  zigpy-xbee = callPackage ../development/python-modules/zigpy-xbee { };
+
   digital-ocean = callPackage ../development/python-modules/digitalocean { };
 
   digi-xbee = callPackage ../development/python-modules/digi-xbee { };
