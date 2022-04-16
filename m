From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.chewie: init at 0.0.24
Date: Sat, 16 Apr 2022 03:58:44 +0000
Message-ID: <168870.patch.5ccbdb9dea68@nixpkgs.nixlore.dev>
In-Reply-To: <168870@nixpkgs.nixlore.dev>
References: <168870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168870/commits/5ccbdb9dea68f9aa3774f3ccb355efac78718ba4
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chewie/default.nix         | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/chewie/default.nix

diff --git a/pkgs/development/python-modules/chewie/default.nix b/pkgs/development/python-modules/chewie/default.nix
new file mode 100644
index 000000000000..c64fe1b9f52e
--- /dev/null
+++ b/pkgs/development/python-modules/chewie/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, pbr
+, eventlet
+, transitions
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "chewie";
+  version = "0.0.24";
+
+  src = fetchFromGitHub {
+    owner = "faucetsdn";
+    repo = "chewie";
+    rev = version;
+    sha256 = "sha256-ppv72wA2LvbnrJNRuOA7eZMqXjrZx4nbP+Gn02IwL9U=";
+  };
+
+  # We are installing from a tarball, so pbr will not be able to derive versioning.
+  PBR_VERSION = version;
+
+  propagatedBuildInputs = [
+    pbr
+    eventlet
+    transitions
+  ];
+
+  pytestFlagsArray = [
+    "--ignore=test/integration"
+    "--ignore=test/fuzzer"
+  ];
+
+  /*
+  Flaky tests due to state machine issues, ref https://github.com/faucetsdn/chewie/blob/master/test/unit/test_chewie.py#L27-L29
+
+        > =========================== short test summary info ============================
+       > FAILED test/unit/test_chewie.py::ChewieTestCase::test_logoff_dot1x - Assertio...
+       > FAILED test/unit/test_chewie.py::ChewieTestCase::test_success_dot1x - Asserti...
+       > ======================== 2 failed, 104 passed in 39.43s ========================
+  */
+
+  disabledTests = [
+    "test_logoff_dot1x"
+    "test_success_dot1x"
+  ];
+
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "EAPOL/802.1x implementation in Python, designed to serve as a library for the Faucet SDN project.";
+    homepage = "https://github.com/faucetsdn/chewie";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7146f29f4c6..caa3a4f2585f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1607,6 +1607,8 @@ in {
 
   chevron = callPackage ../development/python-modules/chevron { };
 
+  chewie = callPackage ../development/python-modules/chewie { };
+
   chex = callPackage ../development/python-modules/chex { };
 
   chiabip158 = callPackage ../development/python-modules/chiabip158 { };
