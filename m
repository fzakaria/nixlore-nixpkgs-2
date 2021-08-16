From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] python3Packages.oslo-serialization: init at 4.1.0
Date: Mon, 16 Aug 2021 02:19:45 +0000
Message-ID: <134282.patch.29263b1da44c@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/29263b1da44cdd2d160f2c359a1a80654510637c
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oslo-serialization/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-serialization/default.nix

diff --git a/pkgs/development/python-modules/oslo-serialization/default.nix b/pkgs/development/python-modules/oslo-serialization/default.nix
new file mode 100644
index 000000000000..73890bd18743
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-serialization/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, msgpack, oslo-utils, pytz
+, stestr, oslotest }:
+
+buildPythonPackage rec {
+  pname = "oslo-serialization";
+  version = "4.1.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "oslo.serialization";
+    sha256 = "0yakvsja145y89j3r7njg826ig0rmyrw5mnvf35qav40vya7gk6f";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    msgpack
+    oslo-utils
+    pytz
+  ];
+
+  checkInputs = [ stestr oslotest ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "oslo_serialization" ];
+
+  meta = with lib; {
+    description = "Oslo Serialization library";
+    homepage = "https://docs.openstack.org/oslo.utils/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecde9a203a02..b5500f0e8650 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5100,6 +5100,8 @@ in {
 
   oslo-i18n = callPackage ../development/python-modules/oslo-i18n { };
 
+  oslo-serialization = callPackage ../development/python-modules/oslo-serialization { };
+
   oslo-utils = callPackage ../development/python-modules/oslo-utils { };
 
   oslotest = callPackage ../development/python-modules/oslotest { };
