From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.beka: init at 0.4.1
Date: Sat, 16 Apr 2022 03:58:41 +0000
Message-ID: <168870.patch.e55a7be7fe7a@nixpkgs.nixlore.dev>
In-Reply-To: <168870@nixpkgs.nixlore.dev>
References: <168870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168870/commits/e55a7be7fe7adf8f141a14dd4a043c234007a116
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beka/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/beka/default.nix

diff --git a/pkgs/development/python-modules/beka/default.nix b/pkgs/development/python-modules/beka/default.nix
new file mode 100644
index 000000000000..b7a655e1df0d
--- /dev/null
+++ b/pkgs/development/python-modules/beka/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, pbr
+, eventlet
+, pytest-cov
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "beka";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "faucetsdn";
+    repo = "beka";
+    rev = version;
+    sha256 = "sha256-rvZjeSmgTG2CxSPHhv1QFM6hVm77v6kIRQiW1TmNlJo=";
+  };
+
+  # We are installing from a tarball, so pbr will not be able to derive versioning.
+  PBR_VERSION = version;
+
+  propagatedBuildInputs = [
+    pbr
+    eventlet
+  ];
+
+  checkInputs = [ pytestCheckHook pytest-cov ];
+
+  meta = with lib; {
+    description = "Basic BGP speaker Python module, can send/receive unicast routes in IPv(4|6)";
+    homepage = "https://github.com/faucetsdn/beka";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 956b8a9e99d1..582d9bc70a73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1189,6 +1189,8 @@ in {
 
   behave = callPackage ../development/python-modules/behave { };
 
+  beka = callPackage ../development/python-modules/beka { };
+
   bellows = callPackage ../development/python-modules/bellows { };
 
   beniget = callPackage ../development/python-modules/beniget { };
