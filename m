From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.urllib3: add optional-dependencies secure back
Date: Thu, 07 Jul 2022 13:07:45 +0000
Message-ID: <180518.patch.7927333d4818@nixpkgs.nixlore.dev>
In-Reply-To: <180518@nixpkgs.nixlore.dev>
References: <180518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180518/commits/7927333d481829ecc1b9e55c0d0cada7aee481f5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index dbcf05c9c52a..790b497bb8f0 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -2,14 +2,18 @@
 , brotli
 , brotlicffi
 , buildPythonPackage
-, python-dateutil
+, certifi
+, cryptography
 , fetchPypi
+, idna
 , isPyPy
 , mock
+, pyopenssl
 , pysocks
 , pytest-freezegun
 , pytest-timeout
 , pytestCheckHook
+, python-dateutil
 , tornado
 , trustme
 }:
@@ -61,9 +65,8 @@ buildPythonPackage rec {
 
   passthru.optional-dependencies = {
     brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
-    # we are removing secure dependencies as they are no longer relevant with py3:
-    # https://urllib3.readthedocs.io/en/stable/reference/contrib/pyopenssl.html
-    # secure = [ certifi cryptography idna pyopenssl ];
+    # Use carefully since pyopenssl is not supported aarch64-darwin
+    secure = [ certifi cryptography idna pyopenssl ];
     socks = [ pysocks ];
   };
 
