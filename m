From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python310Packages.geoip: Normalize attribute, pname, dirname
Date: Thu, 02 Mar 2023 13:34:26 +0000
Message-ID: <219173.patch.b03e5a85b238@nixpkgs.nixlore.dev>
In-Reply-To: <219173@nixpkgs.nixlore.dev>
References: <219173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219173/commits/b03e5a85b238ee793bbdb1b12b854b6c6e6c96ba
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/tremc/default.nix          |  2 +-
 .../python-modules/GeoIP/default.nix          | 28 ------------------
 .../python-modules/geoip/default.nix          | 29 +++++++++++++++++++
 .../python-modules/txtorcon/default.nix       |  4 +--
 pkgs/tools/networking/dnstwist/default.nix    |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 ++-
 7 files changed, 37 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/GeoIP/default.nix
 create mode 100644 pkgs/development/python-modules/geoip/default.nix

diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
index a4b78e250d5c..016ff2aa5e00 100644
--- a/pkgs/applications/networking/p2p/tremc/default.nix
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
     ipy
     pyperclip
   ] ++
-  lib.optional useGeoIP GeoIP;
+  lib.optional useGeoIP geoip;
 
   dontBuild = true;
   doCheck = false;
diff --git a/pkgs/development/python-modules/GeoIP/default.nix b/pkgs/development/python-modules/GeoIP/default.nix
deleted file mode 100644
index 95423a858d06..000000000000
--- a/pkgs/development/python-modules/GeoIP/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{lib, buildPythonPackage, fetchPypi
-, geoip, nose}:
-
-buildPythonPackage rec {
-  pname = "GeoIP";
-  version = "1.3.2";
-
-  nativeCheckInputs = [ nose ];
-  propagatedBuildInputs = [
-    geoip
-  ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1rphxf3vrn8wywjgr397f49s0s22m83lpwcq45lm0h2p45mdm458";
-  };
-
-  # Tests cannot be run because they require data that isn't included in the
-  # release tarball.
-  checkPhase = "true";
-
-  meta = {
-    description = "MaxMind GeoIP Legacy Database - Python API";
-    homepage = "https://www.maxmind.com/";
-    maintainers = with lib.maintainers; [ jluttine ];
-    license = lib.licenses.lgpl21Plus;
-  };
-}
diff --git a/pkgs/development/python-modules/geoip/default.nix b/pkgs/development/python-modules/geoip/default.nix
new file mode 100644
index 000000000000..0db8cb1e4a98
--- /dev/null
+++ b/pkgs/development/python-modules/geoip/default.nix
@@ -0,0 +1,29 @@
+{lib, buildPythonPackage, fetchPypi
+, libgeoip, nose}:
+
+buildPythonPackage rec {
+  pname = "geoip";
+  version = "1.3.2";
+
+  nativeCheckInputs = [ nose ];
+  propagatedBuildInputs = [
+    libgeoip
+  ];
+
+  src = fetchPypi {
+    pname = "GeoIP";
+    inherit version;
+    sha256 = "1rphxf3vrn8wywjgr397f49s0s22m83lpwcq45lm0h2p45mdm458";
+  };
+
+  # Tests cannot be run because they require data that isn't included in the
+  # release tarball.
+  checkPhase = "true";
+
+  meta = {
+    description = "MaxMind GeoIP Legacy Database - Python API";
+    homepage = "https://www.maxmind.com/";
+    maintainers = with lib.maintainers; [ jluttine ];
+    license = lib.licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
index e412b9a87027..6a4a098856b8 100644
--- a/pkgs/development/python-modules/txtorcon/default.nix
+++ b/pkgs/development/python-modules/txtorcon/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , cryptography
 , fetchPypi
-, GeoIP
+, geoip
 , idna
 , incremental
 , lsof
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     pytestCheckHook
     mock
     lsof
-    GeoIP
+    geoip
   ];
 
   doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
diff --git a/pkgs/tools/networking/dnstwist/default.nix b/pkgs/tools/networking/dnstwist/default.nix
index bab81c2069e8..3c70713bedbc 100644
--- a/pkgs/tools/networking/dnstwist/default.nix
+++ b/pkgs/tools/networking/dnstwist/default.nix
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     dnspython
-    GeoIP
+    geoip
     ppdeep
     requests
     tld
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6c20a4da99c..3fa645de155b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -100,6 +100,7 @@ mapAliases ({
   garages-amsterdam = throw "garages-amsterdam has been renamed odp-amsterdam."; # added 2023-01-04
   garminconnect-ha = garminconnect; # added 2022-02-05
   gdtoolkit = throw "gdtoolkit has been promoted to a top-level attribute"; # added 2023-02-15
+  GeoIP = geoip; # added 2023-02-19
   gigalixir = throw "gigalixir has been promoted to a top-level attribute"; # Added 2022-10-02
   gitdb2 = throw "gitdb2 has been deprecated, use gitdb instead."; # added 2020-03-14
   GitPython = gitpython; # added 2022-10-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 985ac8554332..7771d78fdc6b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3773,7 +3773,9 @@ self: super: with self; {
 
   geoip2 = callPackage ../development/python-modules/geoip2 { };
 
-  GeoIP = callPackage ../development/python-modules/GeoIP { };
+  geoip = callPackage ../development/python-modules/geoip {
+    libgeoip = pkgs.geoip;
+  };
 
   geojson = callPackage ../development/python-modules/geojson { };
 
