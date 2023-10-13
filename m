From: "Rakesh Gupta" <rakesh.gupta@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mtcnn: init at 0.1.1
Date: Fri, 13 Oct 2023 12:27:44 +0000
Message-ID: <260878.patch.7fa84694a690@nixpkgs.nixlore.dev>
In-Reply-To: <260878@nixpkgs.nixlore.dev>
References: <260878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260878/commits/7fa84694a690e3654647cb4b9676090c3cdd4646
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mtcnn/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/mtcnn/default.nix

diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
new file mode 100644
index 000000000000..8133de94af09
--- /dev/null
+++ b/pkgs/development/python-modules/mtcnn/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, opencv3
+, tensorflow
+, Keras
+}:
+
+
+buildPythonPackage rec {
+  pname = "mtcnn";
+  version = "0.1.1";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256:0arhh6ir8vrmscgg0i9yi6qz6g7fz10r022a7nw2rrjbb1s755fh";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "opencv-python>=4.1.0" ""
+  '';
+
+  propagatedBuildInputs = [
+    opencv3
+    Keras
+    tensorflow
+  ];
+
+  meta = with lib; {
+    description = "Implementation of the MTCNN face detector for Keras in Python3.4+";
+    homepage = "https://github.com/ipazc/mtcnn";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rakesh4g ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9f547c6b140..570e7de27f6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7023,6 +7023,8 @@ self: super: with self; {
 
   mt-940 = callPackage ../development/python-modules/mt-940 { };
 
+  mtcnn = callPackage ../development/python-modules/mtcnn { };
+
   mullvad-api = callPackage ../development/python-modules/mullvad-api { };
 
   mullvad-closest = callPackage ../development/python-modules/mullvad-closest { };
