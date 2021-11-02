From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.parfive: fix tests, add imports check
Date: Tue, 02 Nov 2021 19:44:43 +0000
Message-ID: <144276.patch.703aa3a94f21@nixpkgs.nixlore.dev>
In-Reply-To: <144276@nixpkgs.nixlore.dev>
References: <144276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144276/commits/703aa3a94f21a90d0d354940e16a27cb1d9e15df
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parfive/default.nix        | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/parfive/default.nix b/pkgs/development/python-modules/parfive/default.nix
index e551dbb3e765..25a8b6eecb08 100644
--- a/pkgs/development/python-modules/parfive/default.nix
+++ b/pkgs/development/python-modules/parfive/default.nix
@@ -1,14 +1,15 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, tqdm
-, aiohttp
-, pytest
 , setuptools-scm
+, aioftp
+, aiohttp
+, tqdm
+, aiofiles
+, pytestCheckHook
 , pytest-localserver
 , pytest-socket
 , pytest-asyncio
-, aioftp
 }:
 
 buildPythonPackage rec {
@@ -30,17 +31,23 @@ buildPythonPackage rec {
     aioftp
   ];
 
+  pythonImportsCheck = [
+    "parfive"
+  ];
+
   checkInputs = [
-    pytest
+    aiofiles
+    pytest-asyncio
     pytest-localserver
     pytest-socket
-    pytest-asyncio
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    # these two tests require network connection
-    pytest parfive -k "not test_ftp and not test_ftp_http"
-  '';
+  disabledTests = [
+    "test_ftp"
+    "test_ftp_pasv_command"
+    "test_ftp_http"
+  ];
 
   meta = with lib; {
     description = "A HTTP and FTP parallel file downloader";
