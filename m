From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbt-core: init at 1.4.4
Date: Thu, 09 Mar 2023 08:36:14 +0000
Message-ID: <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
In-Reply-To: <220305@nixpkgs.nixlore.dev>
References: <220305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220305/commits/75d6051294ecbfa915b527d88770ea0f7f378173
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dbt/default.nix | 178 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |   2 +
 2 files changed, 180 insertions(+)
 create mode 100644 pkgs/development/tools/dbt/default.nix

diff --git a/pkgs/development/tools/dbt/default.nix b/pkgs/development/tools/dbt/default.nix
new file mode 100644
index 000000000000..cd90d9362518
--- /dev/null
+++ b/pkgs/development/tools/dbt/default.nix
@@ -0,0 +1,178 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+, rustPlatform
+}:
+
+let
+  mashumaro = python3Packages.buildPythonPackage rec {
+    pname = "mashumaro";
+    version = "3.3.1"; # dbt wants a specific version
+
+    disabled = python3Packages.pythonOlder "3.6";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-mX7QpM5klnuW/2X1yna45eRZpOx6ag9zYloGcASoAck=";
+    };
+
+    propagatedBuildInputs = with python3Packages; [
+      typing-extensions
+      msgpack
+      pyyaml
+      tomli
+      tomli-w
+      pydantic
+      orjson
+      marshmallow
+      cattrs
+    ];
+
+    pythonImportsCheck = [ "mashumaro" ];
+  };
+
+  logbook = python3Packages.buildPythonPackage rec {
+    pname = "Logbook";
+    version = "1.5.3";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-ZvRUraD1bq5DBm9gSiIrCYk/mMGtwY3xaXEHYbjzL+g=";
+    };
+
+    # Wants to run some kind of connection to something
+    doCheck = false;
+
+    pythonImportsCheck = [ "logbook" ];
+  };
+
+  minimal-snowplow-tracker = python3Packages.buildPythonPackage rec {
+    pname = "minimal-snowplow-tracker";
+    version = "0.0.2";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-rKv3Vy2w5/XL9pg9SV7vVAgfcb45IzDrOq25zLOdqqQ=";
+    };
+
+    propagatedBuildInputs = with python3Packages; [
+      six
+      requests
+    ];
+
+    pythonImportsCheck = [ "snowplow_tracker" ];
+  };
+
+  dbt-extractor = python3Packages.buildPythonPackage rec {
+    pname = "dbt_extractor";
+    version = "0.4.1";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-dbHGZWmewPH/zhuj13b3386AIVbyLnCnucjwtNfoD0I=";
+    };
+
+    cargoDeps = rustPlatform.fetchCargoTarball {
+      inherit src;
+      name = "${pname}-${version}";
+      sha256 = "sha256-COuFqMxgzPEldfdP9WTZjUq504bLF+qopZYfDQeWLzM=";
+    };
+
+    nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
+
+    # No such file or directory: 'setup.py'
+    doCheck = false;
+
+    pythonImportsCheck = [ "dbt_extractor" ];
+  };
+
+  betterproto = python3Packages.buildPythonPackage rec {
+    pname = "betterproto";
+    version = "1.2.5";  # dbt wants a specific version
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-dKOrNGRgVPZ00jbRIpuoGC3C6uhv6ySbhZDvSWzpgD0=";
+    };
+
+    nativeBuildInputs = with python3Packages; [
+      black
+    ];
+
+    propagatedBuildInputs = with python3Packages; [
+      stringcase
+      grpclib
+      jinja2
+      protobuf
+    ];
+
+    pythonImportsCheck = [ "betterproto" ];
+  };
+
+  hologram = python3Packages.buildPythonPackage rec {
+    pname = "hologram";
+    version = "0.0.15";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-ebPQTfhNWp0JwuZp7FvMULFxPsefRoPP3qhVg7QeRvA=";
+    };
+
+    propagatedBuildInputs = with python3Packages; [
+      jsonschema_3
+      python-dateutil
+    ];
+
+    pythonImportsCheck = [ "hologram" ];
+  };
+
+in
+python3Packages.buildPythonApplication rec {
+  pname = "dbt-core";
+  version = "1.4.4";
+
+  src = fetchFromGitHub {
+    owner = "dbt-labs";
+    repo = "dbt-core";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-fE0lyHD889wcHmtUKcxNs7WB94PecW3ub7f2obVyNio=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    cffi
+    mashumaro
+    jinja2
+    sqlparse
+    werkzeug
+    agate
+    networkx
+    logbook
+    minimal-snowplow-tracker
+    dbt-extractor
+    pathspec
+    click
+    packaging
+    colorama
+    betterproto
+    hologram
+  ];
+
+  postUnpack = ''
+    # Find the absolute source root to link correctly to the previous root
+    prevRoot=$(realpath $sourceRoot)
+
+    # Update the source root
+    sourceRoot="$sourceRoot/core"
+  '';
+
+  # ModuleNotFoundError: No module named 'test.test'
+  # Probably picking up the wrong directory for testing
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Enables data analysts and engineers to transform their data using the same practices that software engineers use to build applications.";
+    homepage = "https://getdbt.com/";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ mausch ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39bafa34779d..138681fb9a90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -348,6 +348,8 @@ with pkgs;
 
   cxx-rs = callPackage ../development/libraries/cxx-rs { };
 
+  dbt = callPackage ../development/tools/dbt { };
+
   elfcat = callPackage ../tools/misc/elfcat { };
 
   # Zip file format only allows times after year 1980, which makes e.g. Python
