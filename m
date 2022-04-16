From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.ovs: init at 2.17.0
Date: Sat, 16 Apr 2022 03:58:42 +0000
Message-ID: <168870.patch.b6c03ea184d4@nixpkgs.nixlore.dev>
In-Reply-To: <168870@nixpkgs.nixlore.dev>
References: <168870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168870/commits/b6c03ea184d47b25ee908d126eaf3bf8e28cac68
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ovs/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovs/default.nix

diff --git a/pkgs/development/python-modules/ovs/default.nix b/pkgs/development/python-modules/ovs/default.nix
new file mode 100644
index 000000000000..4adf3b477f4b
--- /dev/null
+++ b/pkgs/development/python-modules/ovs/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, pytest
+, sortedcontainers
+, openvswitch
+}:
+
+buildPythonPackage rec {
+  pname = "ovs";
+  inherit (openvswitch) version src;
+  sourceRoot = "${openvswitch.name}/python";
+
+  # Fix up version generation / directories generation for binaries and stuff by Makefile.
+  # We do not need it here.
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace 'exec(open("ovs/version.py").read())' 'VERSION = "${version}"' \
+      --replace 'open("ovs/dirs.py")' 'pass'
+  '';
+
+  buildInputs = [ pytest openvswitch ];
+
+  propagatedBuildInputs = [ sortedcontainers ];
+
+  doCheck = false; # TODO: test only ovstest
+
+  meta = with lib; {
+    description = "Open vSwitch library for Python.";
+    homepage = "https://github.com/openvswitch/ovs";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 582d9bc70a73..d45c1e62867d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5919,6 +5919,8 @@ in {
 
   ovoenergy = callPackage ../development/python-modules/ovoenergy { };
 
+  ovs = callPackage ../development/python-modules/ovs { };
+
   owslib = callPackage ../development/python-modules/owslib { };
 
   oyaml = callPackage ../development/python-modules/oyaml { };
