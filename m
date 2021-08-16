From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] python3Packages.oslo-context: init at 3.3.0
Date: Mon, 16 Aug 2021 02:19:44 +0000
Message-ID: <134282.patch.9574167d6c58@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/9574167d6c58ac9a8bb55d5e5b62d15780e1d441
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-context/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-context/default.nix

diff --git a/pkgs/development/python-modules/oslo-context/default.nix b/pkgs/development/python-modules/oslo-context/default.nix
new file mode 100644
index 000000000000..2f69ca07cf26
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-context/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, debtcollector
+, stestr, oslotest }:
+
+buildPythonPackage rec {
+  pname = "oslo-context";
+  version = "3.3.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "oslo.context";
+    sha256 = "027w23sspvwx0669an9jrzi17chn5jl5jbgyab1k21zfg670jgyq";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    debtcollector
+  ];
+
+  checkInputs = [ stestr oslotest ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "oslo_context" ];
+
+  meta = with lib; {
+    description = "Oslo Context library";
+    homepage = "https://docs.openstack.org/oslo.context/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4b5227720a8..ecde9a203a02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5096,6 +5096,8 @@ in {
 
   oslo-config = callPackage ../development/python-modules/oslo-config { };
 
+  oslo-context = callPackage ../development/python-modules/oslo-context { };
+
   oslo-i18n = callPackage ../development/python-modules/oslo-i18n { };
 
   oslo-utils = callPackage ../development/python-modules/oslo-utils { };
