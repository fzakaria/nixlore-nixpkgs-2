From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.safeio: init at 1.2
Date: Mon, 04 Apr 2022 10:02:28 +0000
Message-ID: <167158.patch.34829cd77c0e@nixpkgs.nixlore.dev>
In-Reply-To: <167158@nixpkgs.nixlore.dev>
References: <167158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167158/commits/34829cd77c0e069347fab9d35d13f3174fb06956
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/safeio/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/safeio/default.nix

diff --git a/pkgs/development/python-modules/safeio/default.nix b/pkgs/development/python-modules/safeio/default.nix
new file mode 100644
index 000000000000..c4abd22e723a
--- /dev/null
+++ b/pkgs/development/python-modules/safeio/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "safeio";
+  version = "1.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "Animenosekai";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "koun/XMsXKWNEumR6lrso8u9FInRct8fPUt+2fX2Bvg=";
+  };
+
+  patches = [
+    # Adds setup.py and support files. Will be included in the next release
+    (fetchpatch {
+      url = "https://github.com/Animenosekai/safeIO/commit/36169fd16e316feb3d3f23c52881d3cadb331241.patch";
+      sha256 = "0pk61dv3h79cld0xaial57q56ccl294xcikqwnkr3cqg1646jk4r";
+    })
+  ];
+
+  # Module has no tests
+  doCheck = false;
+  pythonImportsCheck = [ "safeIO" ];
+
+  meta = with lib; {
+    description = "Safely write to files in Python even from multiple threads";
+    homepage = "https://github.com/Animenosekai/safeio";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ emilytrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36fe14cb0b57..f266047d03a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9013,6 +9013,8 @@ in {
 
   safe = callPackage ../development/python-modules/safe { };
 
+  safeio = callPackage ../development/python-modules/safeio { };
+
   safety = callPackage ../development/python-modules/safety { };
 
   sagemaker = callPackage ../development/python-modules/sagemaker { };
