From: "Philippe Nguyen" <nphilou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.prometheus_flask_exporter: init at 0.15.4
Date: Sun, 07 Jun 2020 07:25:41 +0000
Message-ID: <89720.patch.450cb365460a@nixpkgs.nixlore.dev>
In-Reply-To: <89720@nixpkgs.nixlore.dev>
References: <89720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89720/commits/450cb365460a7f1937c95c9b8471dd4baf1599bd
X-GitHub-Login: nphilou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus_flask_exporter/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/prometheus_flask_exporter/default.nix

diff --git a/pkgs/development/python-modules/prometheus_flask_exporter/default.nix b/pkgs/development/python-modules/prometheus_flask_exporter/default.nix
new file mode 100644
index 000000000000..1f66f4bd4c15
--- /dev/null
+++ b/pkgs/development/python-modules/prometheus_flask_exporter/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage, fetchPypi, flask, prometheus_client }:
+
+buildPythonPackage rec {
+  pname = "prometheus_flask_exporter";
+  version = "0.15.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c590656b45fa6dd23d81dec3d3dc1e31b17fcba48310f69d0ff31b5c865fc799";
+  };
+
+  propagatedBuildInputs = [
+    flask prometheus_client
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/rycus86/prometheus_flask_exporter";
+    description = "Prometheus exporter for Flask applications";
+    maintainers = with maintainers; [ nphilou ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1ae539fb6f8..a49827ab6222 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4646,6 +4646,8 @@ in {
 
   prometheus_client = callPackage ../development/python-modules/prometheus_client { };
 
+  prometheus_flask_exporter = callPackage ../development/python-modules/prometheus_flask_exporter { };
+
   promise = callPackage ../development/python-modules/promise { };
 
   prompt_toolkit = let
