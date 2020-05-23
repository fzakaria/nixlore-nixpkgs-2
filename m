From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.zigpy-zigate: init at 0.6.1
Date: Sat, 23 May 2020 20:46:51 +0000
Message-ID: <88715.patch.bee43c18b50c@nixpkgs.nixlore.dev>
In-Reply-To: <88715@nixpkgs.nixlore.dev>
References: <88715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88715/commits/bee43c18b50c5bbd4d84c6b56269ca989aee9fe5
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy-zigate/default.nix   | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/zigpy-zigate/default.nix

diff --git a/pkgs/development/python-modules/zigpy-zigate/default.nix b/pkgs/development/python-modules/zigpy-zigate/default.nix
new file mode 100644
index 000000000000..96b6aa6f1865
--- /dev/null
+++ b/pkgs/development/python-modules/zigpy-zigate/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, zigpy, pyserial-asyncio, pycryptodome, voluptuous, aiohttp, crccheck, pyserial
+}:
+
+let
+  pname = "zigpy-zigate";
+  version = "0.6.1";
+
+in buildPythonPackage {
+  inherit pname version;
+
+  buildInputs = [ zigpy pyserial-asyncio pycryptodome voluptuous aiohttp crccheck pyserial ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xxqv65drrr96b9ncwsx9ayd369lpwimj1jjb0d7j6l9lil0wmf5";
+  };
+
+  doCheck = false; # Tries to do requests to remote locations
+
+  meta = with stdenv.lib; {
+    description = "A library which communicates with ZiGate radios for zigpy";
+    homepage = "http://github.com/doudz/zigpy-zigate";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ etu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ccd910897cb..22d144996259 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2600,6 +2600,8 @@ in {
 
   zigpy-xbee = callPackage ../development/python-modules/zigpy-xbee { };
 
+  zigpy-zigate = callPackage ../development/python-modules/zigpy-zigate { };
+
   digital-ocean = callPackage ../development/python-modules/digitalocean { };
 
   digi-xbee = callPackage ../development/python-modules/digi-xbee { };
