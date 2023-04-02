From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.gtfs-realtime-bindings: 0.0.7 -> 1.0.0
Date: Sun, 02 Apr 2023 21:03:18 +0000
Message-ID: <224400.patch.cc84572e3479@nixpkgs.nixlore.dev>
In-Reply-To: <224400@nixpkgs.nixlore.dev>
References: <224400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224400/commits/cc84572e3479634234c8f836c8df0e6e8720cd19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gtfs-realtime-bindings/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
index 3c76b987a12b..99348cb44363 100644
--- a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
+++ b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
@@ -7,15 +7,14 @@
 
 buildPythonPackage rec {
   pname = "gtfs-realtime-bindings";
-  version = "0.0.7";
+  version = "1.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1vav7ah6gpkpi44rk202bwpl345rydg6n9zibzx5p7gcsblcwd45";
-    extension = "zip";
+    sha256 = "sha256-LoztiQRADMk6t+hSCttpNM+mAe2sxvWT/Cy0RIZiu0c=";
   };
 
   propagatedBuildInputs = [
@@ -25,11 +24,13 @@ buildPythonPackage rec {
   # Tests are not shipped, only a tarball for Java is present
   doCheck = false;
 
-  pythonImportsCheck = [ "google.transit" ];
+  pythonImportsCheck = [
+    "google.transit"
+  ];
 
   meta = with lib; {
     description = "Python bindings generated from the GTFS Realtime protocol buffer spec";
-    homepage = "https://github.com/andystewart999/TransportNSW";
+    homepage = "https://github.com/MobilityData/gtfs-realtime-bindings";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ fab ];
   };
