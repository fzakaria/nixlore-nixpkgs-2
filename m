From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] picamera: init at 1.13
Date: Sat, 22 Aug 2020 20:01:06 +0000
Message-ID: <96028.patch.2d4c7d922f59@nixpkgs.nixlore.dev>
In-Reply-To: <96028@nixpkgs.nixlore.dev>
References: <96028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96028/commits/2d4c7d922f59823c56c542182814605b98567b8d
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/picamera/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/picamera/default.nix

diff --git a/pkgs/development/python-modules/picamera/default.nix b/pkgs/development/python-modules/picamera/default.nix
new file mode 100644
index 000000000000..335d3d840735
--- /dev/null
+++ b/pkgs/development/python-modules/picamera/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, numpy
+, fetchPypi
+}:
+let
+  pname = "picamera";
+  version = "1.13";
+in
+buildPythonPackage rec {
+  inherit pname version;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0l1y2qda7ighgm00c8cqajwscwmqac4svlsxm6k5bn7406m1a249";
+  };
+
+  propagatedBuildInputs = [ numpy ];
+
+  meta = with lib; {
+    description = "A pure Python interface to the Raspberry Pi camera module for Python 2.7 (or above) or Python 3.2 (or above).";
+    homepage = "https://github.com/waveform80/picamera";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ cpcloud ];
+    platforms = [ "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd5b52edc90c..cb77d9dea643 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1124,6 +1124,8 @@ in {
 
   pdfx = callPackage ../development/python-modules/pdfx { };
 
+  picamera = callPackage ../development/python-modules/picamera { };
+
   pushover-complete = callPackage ../development/python-modules/pushover-complete { };
 
   pyicloud = callPackage ../development/python-modules/pyicloud { };
