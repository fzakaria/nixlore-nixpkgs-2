From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.vosk: init
Date: Fri, 16 Sep 2022 13:50:11 +0000
Message-ID: <191497.patch.d7612c2eac2d@nixpkgs.nixlore.dev>
In-Reply-To: <191497@nixpkgs.nixlore.dev>
References: <191497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191497/commits/d7612c2eac2dff6c5895b43f89e6d8883c7dc8a5
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vosk/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/vosk/default.nix

diff --git a/pkgs/development/python-modules/vosk/default.nix b/pkgs/development/python-modules/vosk/default.nix
new file mode 100644
index 000000000000..165d08d2d4db
--- /dev/null
+++ b/pkgs/development/python-modules/vosk/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, vosk, cffi, requests, srt, tqdm, websockets }:
+
+buildPythonPackage rec {
+  pname = "vosk";
+  inherit (vosk) version src meta;
+
+  sourceRoot = "source/python";
+
+  postPatch = ''
+    substituteInPlace vosk/__init__.py \
+      --replace "dlldir = os.path.abspath(os.path.dirname(__file__))" 'dlldir = "${vosk}/lib"'
+  '';
+
+  propagatedBuildInputs = [
+    cffi
+    requests
+    srt
+    tqdm
+    websockets
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "vosk" ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d95f5c4beec..9aa521590682 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11562,6 +11562,10 @@ in {
 
   volvooncall = callPackage ../development/python-modules/volvooncall { };
 
+  vosk = callPackage ../development/python-modules/vosk {
+    inherit (pkgs) vosk;
+  };
+
   vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit { };
 
   vpk = callPackage ../development/python-modules/vpk { };
