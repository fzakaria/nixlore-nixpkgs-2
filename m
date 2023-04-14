From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledfx: init at 2.0.64
Date: Fri, 14 Apr 2023 23:11:37 +0000
Message-ID: <226211.patch.4d057d14ba76@nixpkgs.nixlore.dev>
In-Reply-To: <226211@nixpkgs.nixlore.dev>
References: <226211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226211/commits/4d057d14ba766b516d8f585b66dbfe8c00cd0d53
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ledfx/default.nix | 73 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/audio/ledfx/default.nix

diff --git a/pkgs/applications/audio/ledfx/default.nix b/pkgs/applications/audio/ledfx/default.nix
new file mode 100644
index 000000000000..507ce0d9a767
--- /dev/null
+++ b/pkgs/applications/audio/ledfx/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, fetchpatch
+, python3
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "ledfx";
+  version = "2.0.64";
+  format = "setuptools";
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    hash = "sha256-TKRa4PcMd0Jl94XD2WubOhmsxZaUplZeWKsuKz83Rl4=";
+  };
+
+  patches = [
+    # replace tcp-latency which is not packaged with icmplib
+    (fetchpatch {
+      url = "https://github.com/LedFx/LedFx/commit/98cd4256846ae3bdae7094eeacb3b02a4807dc6f.patch";
+      excludes = [
+        # only used in win.spec file which is windows specific
+        "hiddenimports.py"
+      ];
+      hash = "sha256-p9fiLdjZI5fe5Qy2xbJIAtblp/7BwUxAvwjHQy5l9nQ=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"openrgb-python~=0.2.10",' "" \
+      --replace '"pyupdater>=3.1.0",' "" \
+      --replace "'rpi-ws281x>=4.3.0; platform_system == \"Linux\"'," "" \
+      --replace "~=" ">="
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    aiohttp
+    aiohttp-cors
+    aubio
+    certifi
+    cython
+    flux-led
+    icmplib
+    multidict
+    numpy
+    # openrgb-python # not packaged
+    paho-mqtt
+    pillow
+    psutil
+    pyserial
+    pystray
+    # rpi-ws281x # not packaged
+    requests
+    sacn
+    samplerate
+    sentry-sdk
+    sounddevice
+    uvloop
+    voluptuous
+    zeroconf
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "LedFx is a network based LED effect controller with support for advanced real-time audio effects";
+    homepage = "https://github.com/LedFx/LedFx";
+    changelog = "https://github.com/LedFx/LedFx/blob/${version}/CHANGELOG.rst";
+    license = licenses.gpl3Only;
+    maintainers = teams.c3d2.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 183f5d121b06..ff3ca55800cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1360,6 +1360,8 @@ with pkgs;
     wine = null;
   };
 
+  ledfx = callPackage ../applications/audio/ledfx { };
+
   libdislocator = callPackage ../tools/security/afl/libdislocator.nix { };
 
   afpfs-ng = callPackage ../tools/filesystems/afpfs-ng { };
