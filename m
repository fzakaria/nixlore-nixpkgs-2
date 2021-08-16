From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] python3Packages.openstacksdk: init at 0.58.0
Date: Mon, 16 Aug 2021 02:19:48 +0000
Message-ID: <134282.patch.044f8295c2bb@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/044f8295c2bb33460732fd7a39e5628fab81eb50
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openstacksdk/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstacksdk/default.nix

diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
new file mode 100644
index 000000000000..8538d3e014ac
--- /dev/null
+++ b/pkgs/development/python-modules/openstacksdk/default.nix
@@ -0,0 +1,41 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, pyyaml, appdirs, requestsexceptions, jsonpatch, os-service-types, keystoneauth1, munch, decorator, jmespath, iso8601, netifaces, dogpile_cache, cryptography, importlib-metadata }:
+
+buildPythonPackage rec {
+  pname = "openstacksdk";
+  version = "0.58.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0y520jd7nanjqp92ljs2w7x2j5ppxviwhb6j2d1131pn50bqsdnq";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    pyyaml
+    appdirs
+    requestsexceptions
+    jsonpatch
+    os-service-types
+    keystoneauth1
+    munch
+    decorator
+    jmespath
+    iso8601
+    netifaces
+    dogpile_cache
+    cryptography
+    importlib-metadata
+  ];
+
+  # Of ~3800 tests, ~10 are flaky. Maybe at some point this will be fixed and we can enable checks
+  doCheck = false;
+  pythonImportsCheck = [ "openstack" ];
+
+  meta = with lib; {
+    description = "An SDK for building applications to work with OpenStack";
+    homepage = "https://docs.openstack.org/openstacksdk/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9ce6a859a36..a7e1c87650a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5051,6 +5051,8 @@ in {
 
   opensimplex = callPackage ../development/python-modules/opensimplex { };
 
+  openstacksdk = callPackage ../development/python-modules/openstacksdk { };
+
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
   opentracing = callPackage ../development/python-modules/opentracing { };
