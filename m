From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynws: 1.3.1 -> 1.3.2
Date: Fri, 08 Oct 2021 06:49:14 +0000
Message-ID: <140945.patch.3eb47ca5db48@nixpkgs.nixlore.dev>
In-Reply-To: <140945@nixpkgs.nixlore.dev>
References: <140945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140945/commits/3eb47ca5db48642abf8b2bba91d3d6082f0ade20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynws/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynws/default.nix b/pkgs/development/python-modules/pynws/default.nix
index df258cad930b..8de3e0985537 100644
--- a/pkgs/development/python-modules/pynws/default.nix
+++ b/pkgs/development/python-modules/pynws/default.nix
@@ -14,13 +14,14 @@
 buildPythonPackage rec {
   pname = "pynws";
   version = "1.3.2";
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "MatthewFlamm";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0d2x3vlm444aar4wbdg48xzpgwng5m7i2d7h1z0pb6c514747sd1";
+    sha256 = "sha256-oelDDgmFmXXBD/A0EU8tz/J3f0fktcVJVooQUukeXTQ=";
   };
 
   propagatedBuildInputs = [
@@ -36,7 +37,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "pynws" ];
+  pythonImportsCheck = [
+    "pynws"
+  ];
 
   meta = with lib; {
     description = "Python library to retrieve data from NWS/NOAA";
