From: "Wyatt" <wyatt.osterling@wizardwatch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pywayland: init at v0.4.7
Date: Sun, 10 Oct 2021 18:58:55 +0000
Message-ID: <141204.patch.156e8af95085@nixpkgs.nixlore.dev>
In-Reply-To: <141204@nixpkgs.nixlore.dev>
References: <141204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141204/commits/156e8af95085cbf054ac5348eb43aefaeb9d5ed9
X-GitHub-Login: wizardwatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywayland/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywayland/default.nix

diff --git a/pkgs/development/python-modules/pywayland/default.nix b/pkgs/development/python-modules/pywayland/default.nix
new file mode 100644
index 000000000000..914503aa2d2b
--- /dev/null
+++ b/pkgs/development/python-modules/pywayland/default.nix
@@ -0,0 +1,37 @@
+{ pytest
+, cffi
+, wayland
+, pkg-config
+, buildPythonApplication
+, fetchFromGitHub
+, setuptools
+}:
+buildPythonApplication rec {
+  name = "pywayland-${version}";
+  version = "0.4.7";
+  src = fetchFromGitHub {
+    owner = "flacjacket";
+    repo = "pywayland";
+    rev = "v${version}";
+    sha256 = "bFjw8sjB+Zo4F5i2Jo7srMa8po+URcLVvu1QoU9scvM=";
+  };
+  nativeBuildInputs = [
+    setuptools
+    cffi
+    wayland
+  ];
+  propagatedBuildInputs = nativeBuildInputs;
+  preBuild = ''
+        python ./pywayland/ffi_build.py
+        python -m pywayland.scanner
+  '';
+  checkInputs = [
+    pytest
+    pkg-config
+  ];
+  checkPhase = ''
+    export XDG_RUNTIME_DIR=/tmp
+    pytest
+  '';
+  doCheck = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18c5484a9b18..924f69432374 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8582,6 +8582,8 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
+  pywayland = with python39Packages; callPackage ../development/python-modules/pywayland { };
+
   pystring = callPackage ../development/libraries/pystring {};
 
   rbw = callPackage ../tools/security/rbw {
