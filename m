From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] python3Packages.python-cinderclient: init at 8.0.0
Date: Mon, 16 Aug 2021 02:19:52 +0000
Message-ID: <134282.patch.cdd76fa80c5f@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/cdd76fa80c5f5604bd78fb51404a0975499006ea
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-cinderclient/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-cinderclient/default.nix

diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
new file mode 100644
index 000000000000..b79d28a20a4e
--- /dev/null
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -0,0 +1,37 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, prettytable, keystoneauth1, simplejson, oslo-i18n, oslo-utils, requests, stevedore
+, stestr, requests-mock, ddt, oslo-serialization }:
+
+buildPythonPackage rec {
+  pname = "python-cinderclient";
+  version = "8.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "05pizhgkvpr4grcybzpih8fgrwdady22c7frazvp7av441b8rvac";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    prettytable
+    keystoneauth1
+    simplejson
+    oslo-i18n
+    oslo-utils
+    requests
+    stevedore
+  ];
+
+  checkInputs = [ stestr requests-mock ddt oslo-serialization ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "cinderclient" ];
+
+  meta = with lib; {
+    description = "OpenStack Block Storage API Client Library";
+    homepage = "https://docs.openstack.org/python-cinderclient/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb180aff2518..d5cdc7e25c3e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7049,6 +7049,8 @@ in {
 
   python-box = callPackage ../development/python-modules/python-box { };
 
+  python-cinderclient = callPackage ../development/python-modules/python-cinderclient { };
+
   python-constraint = callPackage ../development/python-modules/python-constraint { };
 
   python-crontab = callPackage ../development/python-modules/python-crontab { };
