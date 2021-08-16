From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] python3Packages.python-keystoneclient: init at 4.2.0
Date: Mon, 16 Aug 2021 02:19:51 +0000
Message-ID: <134282.patch.036e45ae558e@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/036e45ae558e67c9ae2aa7f422ae8c9a55b8e4ca
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-keystoneclient/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-keystoneclient/default.nix

diff --git a/pkgs/development/python-modules/python-keystoneclient/default.nix b/pkgs/development/python-modules/python-keystoneclient/default.nix
new file mode 100644
index 000000000000..f5b6ab067b8f
--- /dev/null
+++ b/pkgs/development/python-modules/python-keystoneclient/default.nix
@@ -0,0 +1,38 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, debtcollector, keystoneauth1, oslo-config, oslo-serialization, oslo-utils, requests, six, stevedore
+, stestr, testresources, testscenarios, requests-mock, openssl }:
+
+buildPythonPackage rec {
+  pname = "python-keystoneclient";
+  version = "4.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "12jsiw82x2zcn8sf78xisf85kr28gl3jqj46a0wxx59v91p44j02";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    debtcollector
+    keystoneauth1
+    oslo-config
+    oslo-serialization
+    oslo-utils
+    requests
+    six
+    stevedore
+  ];
+
+  checkInputs = [ stestr testresources testscenarios requests-mock openssl ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "keystoneclient" ];
+
+  meta = with lib; {
+    description = "Client Library for OpenStack Identity";
+    homepage = "https://docs.openstack.org/python-keystoneclient/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3add8b9af83..bb180aff2518 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5480,6 +5480,8 @@ in {
 
   python-juicenet = callPackage ../development/python-modules/python-juicenet { };
 
+  python-keystoneclient = callPackage ../development/python-modules/python-keystoneclient { };
+
   python-lsp-black = callPackage ../development/python-modules/python-lsp-black { };
 
   python-openems = callPackage ../development/python-modules/python-openems { };
