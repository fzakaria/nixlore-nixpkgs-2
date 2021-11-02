From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parfive: disable network test
Date: Tue, 02 Nov 2021 16:38:16 +0000
Message-ID: <144261.patch.9848ed8baa7f@nixpkgs.nixlore.dev>
In-Reply-To: <144261@nixpkgs.nixlore.dev>
References: <144261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144261/commits/9848ed8baa7f4ab98d806e36955f661179bae239
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parfive/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/parfive/default.nix b/pkgs/development/python-modules/parfive/default.nix
index e551dbb3e765..9d227ade34d0 100644
--- a/pkgs/development/python-modules/parfive/default.nix
+++ b/pkgs/development/python-modules/parfive/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , tqdm
 , aiohttp
-, pytest
+, pytestCheckHook
 , setuptools-scm
 , pytest-localserver
 , pytest-socket
@@ -31,16 +31,17 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    pytest
+    pytestCheckHook
     pytest-localserver
     pytest-socket
     pytest-asyncio
   ];
 
-  checkPhase = ''
-    # these two tests require network connection
-    pytest parfive -k "not test_ftp and not test_ftp_http"
-  '';
+  disabledTests = [
+    # no network access
+    "test_ftp"
+    "aiofiles"
+  ];
 
   meta = with lib; {
     description = "A HTTP and FTP parallel file downloader";
