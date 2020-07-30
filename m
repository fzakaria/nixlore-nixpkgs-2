From: "Ruby Iris Juric" <ruby@srxl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pebble-sdk: init at 4.5
Date: Thu, 30 Jul 2020 14:28:01 +0000
Message-ID: <94235.patch.eab7df62dace@nixpkgs.nixlore.dev>
In-Reply-To: <94235@nixpkgs.nixlore.dev>
References: <94235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94235/commits/eab7df62daced775c04220d626d495caad679a2c
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 .../development/mobile/pebble-sdk/default.nix |  93 ++++++++++++++
 .../mobile/pebble-sdk/exec-phonesim.patch     |  10 ++
 .../pebble-sdk/fix-virtualenv-commands.patch  |  20 +++
 .../mobile/pebble-sdk/python-libs.nix         | 121 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 6 files changed, 252 insertions(+)
 create mode 100644 pkgs/development/mobile/pebble-sdk/default.nix
 create mode 100644 pkgs/development/mobile/pebble-sdk/exec-phonesim.patch
 create mode 100644 pkgs/development/mobile/pebble-sdk/fix-virtualenv-commands.patch
 create mode 100644 pkgs/development/mobile/pebble-sdk/python-libs.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index afd66bf1823b..320213ca49d0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7624,6 +7624,12 @@
       fingerprint = "0EC3 FA89 EFBA B421 F82E  40B0 2567 6BCB FFAD 76B1";
     }];
   };
+  sorixelle = {
+    email = "ruby@srxl.me";
+    github = "Sorixelle";
+    githubId = 38685302;
+    name = "Ruby Iris Juric";
+  };
   sorki = {
     email = "srk@48.io";
     github = "sorki";
diff --git a/pkgs/development/mobile/pebble-sdk/default.nix b/pkgs/development/mobile/pebble-sdk/default.nix
new file mode 100644
index 000000000000..936a7e2dd9fe
--- /dev/null
+++ b/pkgs/development/mobile/pebble-sdk/default.nix
@@ -0,0 +1,93 @@
+{ stdenv, lib, fetchurl
+, autoPatchelfHook, makeWrapper
+, dtc, expat, freetype, glib, ncurses5, nodejs, pixman, python27
+, python27Packages, SDL, xorg, zlib }:
+
+let
+  pebbleRpath = lib.makeLibraryPath [ freetype stdenv.cc.cc.lib zlib ];
+  pythonLibs = import ./python-libs.nix { inherit fetchurl lib python27; };
+  pythonEnv = python27.buildEnv.override {
+    ignoreCollisions = true;
+    extraLibs = with python27Packages; builtins.attrValues pythonLibs ++ [
+      colorama
+      enum34
+      httplib2
+      oauth2client
+      packaging
+      pyasn1
+      pyasn1-modules
+      pyqrcode
+      pyserial
+      requests
+      rsa
+      virtualenv
+      websocket_client
+    ];
+  };
+in stdenv.mkDerivation rec {
+  name = "pebble-sdk";
+  version = "4.5";
+
+  src = fetchurl {
+    url = https://developer.rebble.io/s3.amazonaws.com/assets.getpebble.com/pebble-tool/pebble-sdk-4.5-linux64.tar.bz2;
+    sha256 = "15yiypx9rnwyzsn4s4z1wmn1naw6mk7dpsiljmw3078ag66z1ca7";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+  buildInputs = [
+    dtc
+    expat
+    glib
+    ncurses5
+    pixman
+    pythonEnv
+    SDL
+    stdenv.cc.cc.lib
+    xorg.libX11
+  ];
+  propagatedBuildInputs = [ freetype nodejs zlib ];
+
+  # exec-phonesim: Nix wraps python scripts in a shell script. The SDK tool
+  # tries to call the phone simulator with python, so patch it to call it
+  # directly.
+  # fix-virtualenv-commands: The SDK tool was written expecting an older version
+  # of virtualenv (13.1.0). It works fine with newer versions, but it uses a
+  # flag (--no-site-packages) that was removed and made default behaviour. Patch
+  # the tool to not use that flag.
+  patches = [
+    ./exec-phonesim.patch
+    ./fix-virtualenv-commands.patch
+  ];
+
+  installPhase = ''
+    mkdir -p $out/
+    ln -sf $out/pebble-tool/pebble.py bin/pebble
+    cp -ax . $out
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/pebble \
+      --prefix LD_LIBRARY_PATH : "${pebbleRpath}" \
+      --set PEBBLE_PATH $out/ \
+      --set PEBBLE_TOOLCHAIN_PATH $out/arm-cs-tools/bin \
+      --set PEBBLE_QEMU_PATH $out/bin/qemu-pebble \
+      --set PHONESIM_PATH ${pythonLibs.pypkjs}/bin/pypkjs \
+      --set PATH $PATH:${nodejs}/bin
+
+    # GDB requires this environment variable to be set, otherwise it just spits
+    # out a cryptic "ImportError: No module named site" on startup.
+    wrapProgram $out/arm-cs-tools/bin/arm-none-eabi-gdb \
+      --set PYTHONPATH ${pythonEnv}/lib/python2.7
+  '';
+
+  meta = with lib; {
+    homepage = https://developer.rebble.io/developer.pebble.com/index.html;
+    description = "The SDK for developing watchfaces and watchapps for Pebble smartwatches";
+
+    # https://developer.rebble.io/developer.pebble.com/legal/sdk-license/index.html
+    license = licenses.unfree;
+
+    platforms = platforms.linux;
+    maintainers = [ maintainers.sorixelle ];
+  };
+}
diff --git a/pkgs/development/mobile/pebble-sdk/exec-phonesim.patch b/pkgs/development/mobile/pebble-sdk/exec-phonesim.patch
new file mode 100644
index 000000000000..16a10bbe6a65
--- /dev/null
+++ b/pkgs/development/mobile/pebble-sdk/exec-phonesim.patch
@@ -0,0 +1,10 @@
+--- a/pebble-tool/pebble_tool/sdk/emulator.py
++++ b/pebble-tool/pebble_tool/sdk/emulator.py
+@@ -304,7 +304,6 @@
+                                    "layouts.json")
+
+         command = [
+-            sys.executable,
+             phonesim_bin,
+             "--qemu", "localhost:{}".format(self.qemu_port),
+             "--port", str(self.pypkjs_port),
diff --git a/pkgs/development/mobile/pebble-sdk/fix-virtualenv-commands.patch b/pkgs/development/mobile/pebble-sdk/fix-virtualenv-commands.patch
new file mode 100644
index 000000000000..892efbcb3d35
--- /dev/null
+++ b/pkgs/development/mobile/pebble-sdk/fix-virtualenv-commands.patch
@@ -0,0 +1,20 @@
+--- a/pebble-tool/pebble_tool/sdk/manager.py
++++ b/pebble-tool/pebble_tool/sdk/manager.py
+@@ -113,7 +113,7 @@
+                 t.extractall(path)
+             virtualenv_path = os.path.join(path, ".env")
+             print("Preparing virtualenv... (this may take a while)")
+-            subprocess.check_call([sys.executable, "-m", "virtualenv", virtualenv_path, "--no-site-packages"])
++            subprocess.check_call([sys.executable, "-m", "virtualenv", virtualenv_path])
+             print("Installing dependencies...")
+             subprocess.check_call([os.path.join(virtualenv_path, "bin", "python"), "-m", "pip", "install", "-r",
+                                    os.path.join(path, "sdk-core", "requirements.txt")],
+@@ -252,7 +252,7 @@
+             }, f)
+
+         print("Preparing virtualenv... (this may take a while)")
+-        subprocess.check_call([sys.executable, "-m", "virtualenv", env_path, "--no-site-packages"])
++        subprocess.check_call([sys.executable, "-m", "virtualenv", env_path])
+         print("Installing dependencies...")
+         print("This may fail installing Pillow==2.0.0. In that case, question why we still force 2.0.0 anyway.")
+         if sys.platform.startswith('darwin'):
diff --git a/pkgs/development/mobile/pebble-sdk/python-libs.nix b/pkgs/development/mobile/pebble-sdk/python-libs.nix
new file mode 100644
index 000000000000..5c48a4c62a4a
--- /dev/null
+++ b/pkgs/development/mobile/pebble-sdk/python-libs.nix
@@ -0,0 +1,121 @@
+{ lib, fetchurl, python27 }:
+
+with python27.pkgs; rec {
+  gevent = buildPythonPackage rec {
+    pname = "gevent";
+    version = "1.1.1";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "1smf3kvidpdiyi2c81alal74p2zm0clrm6xbyy6y1k9a3f2vkrbf";
+    };
+
+    doCheck = false;
+
+    propagatedBuildInputs = [
+      greenlet
+    ];
+  };
+
+  gevent-websocket = buildPythonPackage rec {
+    pname = "gevent-websocket";
+    version = "0.9.3";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "07rqwfpbv13mk6gg8mf0bmvcf6siyffjpgai1xd8ky7r801j4xb4";
+    };
+
+    propagatedBuildInputs = [
+      gevent
+      greenlet
+    ];
+  };
+
+  libpebble2 = buildPythonPackage rec {
+    pname = "libpebble2";
+    version = "0.0.26";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "16n69xxma7k8mhl8birdwa0fsqvf902g08s80mjb477s4dcxrvaz";
+    };
+
+    doCheck = false;
+
+    propagatedBuildInputs = [
+      enum34
+      pyserial
+      six
+      websocket_client
+    ];
+  };
+
+  peewee = buildPythonPackage rec {
+    pname = "peewee";
+    version = "2.4.7";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "1ga7xls24aixmciibjkh59pfv5na5dqsz843v9lsjci343xw9lca";
+    };
+
+    doCheck = false;
+  };
+
+  progressbar2 = buildPythonPackage rec {
+    pname = "progressbar2";
+    version = "2.7.3";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "155pf01ca6jrl9jyjr80fprnzjy33mxrnsdj1pjwiqzbab3zyrl3";
+    };
+
+    nativeBuildInputs = [ pytestrunner ];
+  };
+
+  pypkjs = buildPythonPackage rec {
+    pname = "pypkjs";
+    version = "1.0.6";
+    src = fetchurl {
+      url = https://s3-us-west-2.amazonaws.com/pebble-sdk-homebrew/pypkjs-1.0.6.tar.gz;
+      sha256 = "1wxhm5ysv1n03fddy5wywwqks7f2kxkr8pjhd0gzhp560yq5z823";
+    };
+
+    propagatedBuildInputs = [
+      gevent
+      gevent-websocket
+      greenlet
+      libpebble2
+      netaddr
+      peewee
+      pygeoip
+      pypng
+      dateutil
+      requests
+      sh
+      six
+      websocket_client
+      wsgiref
+    ];
+
+    prePatch = ''
+      substituteInPlace requirements.txt --replace "==" ">="
+    '';
+  };
+
+  pypng = buildPythonPackage rec {
+    pname = "pypng";
+    version = "0.0.20";
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "02qpa22ls41vwsrzw9r9qhj1nhq05p03hb5473pay6y980s86chh";
+    };
+  };
+
+  wsgiref = buildPythonPackage rec {
+    pname = "wsgiref";
+    version = "0.1.2";
+    src = fetchPypi {
+      inherit pname version;
+      extension = "zip";
+      sha256 = "0y8fyjmpq7vwwm4x732w97qbkw78rjwal5409k04cw4m03411rn7";
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e61e8e51b79..21bcb1ce3b62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10995,6 +10995,8 @@ in
 
   pax-rs = callPackage ../development/tools/pax-rs { };
 
+  pebble-sdk = callPackage ../development/mobile/pebble-sdk { };
+
   peg = callPackage ../development/tools/parsing/peg { };
 
   pgcli = pkgs.python3Packages.pgcli;
