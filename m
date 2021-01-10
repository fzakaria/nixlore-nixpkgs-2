From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.deezer-py: init at 0.0.15
Date: Sun, 10 Jan 2021 13:05:43 +0000
Message-ID: <108942.patch.c6b1d8ad0381@nixpkgs.nixlore.dev>
In-Reply-To: <108942@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942/commits/c6b1d8ad03817408e3aabc6735a674e2d8dc6117
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deezer-py/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/deezer-py/default.nix

diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
new file mode 100644
index 000000000000..824ad6f8015e
--- /dev/null
+++ b/pkgs/development/python-modules/deezer-py/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, requests
+, eventlet
+}:
+
+buildPythonPackage rec {
+  pname = "deezer-py";
+  version = "0.0.15";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2g/GbJ/XMzyT2SDGaBXkf0LZrebvqFzW8yGsEBzK5Gk=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    eventlet
+  ];
+
+  doCheck = false; # tcp: protocol not found
+
+  meta = with lib; {
+    description = "A wrapper for all Deezer's APIs";
+    homepage = "https://git.rip/RemixDev/deezer-py";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ luc65r ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc390b22213f..9aed5c7d702b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1737,6 +1737,12 @@ in {
 
   deeptoolsintervals = callPackage ../development/python-modules/deeptoolsintervals { };
 
+  deezer-py = callPackage ../development/python-modules/deezer-py {
+    eventlet = self.eventlet.override {
+      dnspython = self.dnspython_1;
+    };
+  };
+
   deezer-python = callPackage ../development/python-modules/deezer-python { };
 
   defcon = callPackage ../development/python-modules/defcon { };
