From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.jaeger-client: init 4.6.1
Date: Fri, 03 Sep 2021 01:25:54 +0000
Message-ID: <136533.patch.ba79d3b10c1e@nixpkgs.nixlore.dev>
In-Reply-To: <136533@nixpkgs.nixlore.dev>
References: <136533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136533/commits/ba79d3b10c1e1a84d62339b7d3e8330fc8ce2b8e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaeger-client/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/jaeger-client/default.nix

diff --git a/pkgs/development/python-modules/jaeger-client/default.nix b/pkgs/development/python-modules/jaeger-client/default.nix
new file mode 100644
index 000000000000..3ccb86004b6e
--- /dev/null
+++ b/pkgs/development/python-modules/jaeger-client/default.nix
@@ -0,0 +1,50 @@
+{ lib, fetchPypi, buildPythonPackage
+, threadloop, thrift, tornado, opentracing
+, mock, pycurl, pytest, pytest-cov, coverage, pytest-timeout, pytest-tornado, pytest-benchmark, pytest-localserver, flake8/*, flake8-quotes */, codecov/*, tchannel, opentracing_instrumentation */, prometheus-client
+}:
+
+buildPythonPackage rec {
+  pname = "jaeger-client";
+  version = "4.6.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "3bc27ad77e035efd0899f377a15f180467fec44b2afbf5be0660cc888a2a4ac3";
+  };
+
+  propagatedBuildInputs = [
+    threadloop
+    thrift
+    tornado
+    opentracing
+  ];
+
+  checkInputs = [
+    mock
+    pycurl
+    pytest
+    pytest-cov
+    coverage
+    pytest-timeout
+    pytest-tornado
+    pytest-benchmark
+    pytest-localserver
+    flake8
+    # flake8-quotes # Missing dependency
+    codecov
+    # tchannel # Missing dependency
+    # opentracing_instrumentation # Missing dependency
+    prometheus-client
+  ];
+  doCheck = false;
+
+  pythonImportsCheck = [ "jaeger_client" ];
+
+  meta = with lib; {
+    description = "Jaeger bindings for Python OpenTracing API";
+    downloadPage = "https://pypi.org/project/jaeger-client/";
+    homepage = "https://github.com/jaegertracing/jaeger-client-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de99651cca6a..d7c004c40ec1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3706,6 +3706,8 @@ in {
 
   j2cli = callPackage ../development/python-modules/j2cli { };
 
+  jaeger-client = callPackage ../development/python-modules/jaeger-client { };
+
   janus = callPackage ../development/python-modules/janus { };
 
   jaraco_classes = callPackage ../development/python-modules/jaraco_classes { };
