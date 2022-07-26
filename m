From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.requests-wsgi-adapter: init at 0.4.1
Date: Tue, 26 Jul 2022 14:53:50 +0000
Message-ID: <182981.patch.b4c4869942dc@nixpkgs.nixlore.dev>
In-Reply-To: <182981@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981/commits/b4c4869942dc2513701e7ec124343ba106f28e67
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requests-wsgi-adapter/default.nix         | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-wsgi-adapter/default.nix

diff --git a/pkgs/development/python-modules/requests-wsgi-adapter/default.nix b/pkgs/development/python-modules/requests-wsgi-adapter/default.nix
new file mode 100644
index 000000000000..77386c21a869
--- /dev/null
+++ b/pkgs/development/python-modules/requests-wsgi-adapter/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "requests-wsgi-adapter";
+  version = "0.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-WncJ6Qq/SdGB9sMqo3eUU39yXeD23UI2K8jIyQgSyHg=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+  ];
+
+  # tests are not contained in pypi-release
+  doCheck = false;
+
+  meta = with lib; {
+    description = "WSGI Transport Adapter for Requests";
+    homepage = "https://github.com/seanbrant/requests-wsgi-adapter";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ betaboon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 641cde900b0e..cc134cdee47b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9380,6 +9380,8 @@ in {
 
   requests-unixsocket = callPackage ../development/python-modules/requests-unixsocket { };
 
+  requests-wsgi-adapter = callPackage ../development/python-modules/requests-wsgi-adapter { };
+
   requirements-detector = callPackage ../development/python-modules/requirements-detector { };
 
   requirements-parser = callPackage ../development/python-modules/requirements-parser { };
