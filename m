From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] python3Packages.hacking: init at 4.1.0
Date: Mon, 16 Aug 2021 02:19:38 +0000
Message-ID: <134282.patch.aa6dd6f70baa@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/aa6dd6f70baa51a5eb7b8e44e65599024359dd8f
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hacking/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/hacking/default.nix

diff --git a/pkgs/development/python-modules/hacking/default.nix b/pkgs/development/python-modules/hacking/default.nix
new file mode 100644
index 000000000000..3155b4d013bf
--- /dev/null
+++ b/pkgs/development/python-modules/hacking/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, flake8
+, stestr, eventlet, ddt, testtools, testscenarios }:
+
+buildPythonPackage rec {
+  pname = "hacking";
+  version = "4.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0fg19rlcky3n1y1ri61xyjp7534yzf8r102z9dw3zqg93f4kj20m";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt --replace "flake8<3.9.0,>=3.8.0" "flake8"
+  '';
+
+  propagatedBuildInputs = [
+    pbr
+    flake8
+  ];
+
+  checkInputs = [ stestr eventlet ddt testtools testscenarios ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "hacking" ];
+
+  meta = with lib; {
+    description = "OpenStack Hacking Guideline Enforcement";
+    homepage = "https://docs.openstack.org/hacking/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc2c5fab2bf2..e4312513e6cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3247,6 +3247,8 @@ in {
 
   hachoir = callPackage ../development/python-modules/hachoir { };
 
+  hacking = callPackage ../development/python-modules/hacking { };
+
   hdate = callPackage ../development/python-modules/hdate { };
 
   ha-ffmpeg = callPackage ../development/python-modules/ha-ffmpeg { };
