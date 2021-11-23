From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.luftdaten: 0.6.5 -> 0.7.0
Date: Tue, 23 Nov 2021 06:05:57 +0000
Message-ID: <147096.patch.9f112601cd3f@nixpkgs.nixlore.dev>
In-Reply-To: <147096@nixpkgs.nixlore.dev>
References: <147096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147096/commits/9f112601cd3f84400714c9c06675e4fd47b77d4e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/luftdaten/default.nix          | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/luftdaten/default.nix b/pkgs/development/python-modules/luftdaten/default.nix
index 71daa4bdbfa4..88c8edc5fc13 100644
--- a/pkgs/development/python-modules/luftdaten/default.nix
+++ b/pkgs/development/python-modules/luftdaten/default.nix
@@ -1,17 +1,24 @@
-{ lib, buildPythonPackage, isPy3k, fetchPypi, aiohttp, async-timeout }:
+{ lib, buildPythonPackage, isPy3k, fetchPypi, httpx }:
 
 buildPythonPackage rec {
   pname = "luftdaten";
-  version = "0.6.5";
+  version = "0.7.0";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-5SFb+psULyg9UKVY3oJPNLF3TGS/W+Bxoj79iTzReL4=";
+    sha256 = "sha256-D1eMZ8lvqgW0u9DvzSR2wkoMu1aXUchbckhfTTAwH1I=";
   };
 
-  propagatedBuildInputs = [ aiohttp async-timeout ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "httpx>=0.20.0,<0.21.0" "httpx"
+  '';
+
+  propagatedBuildInputs = [
+    httpx
+  ];
 
   # No tests implemented
   doCheck = false;
