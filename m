From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.ripe-atlas-cousteau: init at 1.4.2
Date: Sun, 21 Aug 2022 10:47:54 +0000
Message-ID: <187716.patch.e8c7efb51d03@nixpkgs.nixlore.dev>
In-Reply-To: <187716@nixpkgs.nixlore.dev>
References: <187716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187716/commits/e8c7efb51d03c9ce539f963e092b1d726e9204a9
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ripe-atlas-cousteau/default.nix           | 59 +++++++++++++++++++
 .../ripe-atlas-cousteau/update.sh             |  5 ++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
 create mode 100755 pkgs/development/python-modules/ripe-atlas-cousteau/update.sh

diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
new file mode 100644
index 000000000000..54b8ccd7241c
--- /dev/null
+++ b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, python-dateutil
+, socketio-client
+, requests
+, websocket-client
+, funcsigs
+, setuptools
+, nose
+, coverage
+, mock
+, jsonschema
+, buildPythonPackage
+, fetchFromGitHub }:
+buildPythonPackage rec {
+  pname = "ripe-atlas-cousteau";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "RIPE-NCC";
+    repo = "ripe-atlas-cousteau";
+    # 1.4.2 tag is not here...
+    rev = if version == "1.4.2" then "${version}" else "v${version}";
+    sha256 = "sha256-hEuqun39NLocFIi2lCftRvkEBbLTeST1wcnGg+l2Oc0=";
+  };
+
+
+  postPatch = ''
+    # websocket-client is a transitive dependency of socketio-client.
+    # <0.99 is not necessary.
+    substituteInPlace setup.py \
+      --replace "websocket-client<0.99" "websocket-client"
+  '';
+
+
+  propagatedBuildInputs = [
+    python-dateutil
+    requests
+    websocket-client
+    socketio-client
+  ];
+
+  checkInputs = [
+    funcsigs # For Python 3.3, which is supposed to be EOL.
+    setuptools
+    nose
+    coverage
+    mock
+    jsonschema
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "A Python client library for RIPE ATLAS API";
+    homepage = "https://github.com/RIPE-NCC/ripe-atlas-cousteau";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/update.sh b/pkgs/development/python-modules/ripe-atlas-cousteau/update.sh
new file mode 100755
index 000000000000..8041b2a8a9fb
--- /dev/null
+++ b/pkgs/development/python-modules/ripe-atlas-cousteau/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+set -eu -o pipefail
+
+nix-update python3Packages.ripe-atlas-cousteau
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a31c10f039f..139c077a6498 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8476,6 +8476,8 @@ in {
 
   ring-doorbell = callPackage ../development/python-modules/ring-doorbell { };
 
+  ripe-atlas-cousteau = callPackage ../development/python-modules/ripe-atlas-cousteau { };
+
   riprova = callPackage ../development/python-modules/riprova { };
 
   ripser = callPackage ../development/python-modules/ripser { };
