From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.python-nmap: 0.6.4 -> 0.7.1
Date: Tue, 12 Oct 2021 00:19:11 +0000
Message-ID: <141305.patch.90cb25cea17d@nixpkgs.nixlore.dev>
In-Reply-To: <141305@nixpkgs.nixlore.dev>
References: <141305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141305/commits/90cb25cea17d8e22da4665410a06ab6e6e811f8a
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-nmap/default.nix       | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-nmap/default.nix b/pkgs/development/python-modules/python-nmap/default.nix
index 745d6c67eac7..1cb3559b049b 100644
--- a/pkgs/development/python-modules/python-nmap/default.nix
+++ b/pkgs/development/python-modules/python-nmap/default.nix
@@ -6,22 +6,28 @@
 
 buildPythonPackage rec {
   pname = "python-nmap";
-  version = "0.6.4";
+  version = "0.7.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "013q2797d9sf6mrj7x1hqfcql5gqgg50zgiifp2yypfa4k8cwjsx";
+    sha256 = "sha256-91r2uR3Y47DDH4adsyFj9iraaGlF5bfCX4S8D3+tO2Q=";
   };
 
-  propagatedBuildInputs = [ nmap ];
+  propagatedBuildInputs = [
+    nmap
+  ];
 
   postPatch = ''
-    substituteInPlace setup.cfg --replace "universal=3" "universal=1"
+    substituteInPlace setup.cfg \
+      --replace "universal=3" "universal=1"
   '';
 
   # Tests requires sudo and performs scans
   doCheck = false;
-  pythonImportsCheck = [ "nmap" ];
+
+  pythonImportsCheck = [
+    "nmap"
+  ];
 
   meta = with lib; {
     description = "Python library which helps in using nmap";
