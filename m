From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.geoip2: Disable tests broken on Python 3.11
Date: Wed, 15 Feb 2023 18:34:57 +0000
Message-ID: <216511.patch.58fd39a48707@nixpkgs.nixlore.dev>
In-Reply-To: <216511@nixpkgs.nixlore.dev>
References: <216511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216511/commits/58fd39a48707e3ef21c9a0b4bc6dcd70f89a08c4
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoip2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
index 0563b8ae997a..cbed31c57220 100644
--- a/pkgs/development/python-modules/geoip2/default.nix
+++ b/pkgs/development/python-modules/geoip2/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, lib, fetchPypi, pythonOlder
+{ buildPythonPackage, lib, fetchPypi, pythonOlder, pythonAtLeast
 , aiohttp
 , maxminddb
 , mocket
@@ -30,6 +30,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = lib.optional (pythonAtLeast "3.11") "TestAsyncClient";
+
   pythonImportsCheck = [ "geoip2" ];
 
   meta = with lib; {
