From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_syncserver:_1.8.0_=E2=86=92_1.9.1?=
Date: Thu, 02 Sep 2021 01:55:50 +0000
Message-ID: <136435.patch.120a1d5a5853@nixpkgs.nixlore.dev>
In-Reply-To: <136435@nixpkgs.nixlore.dev>
References: <136435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136435/commits/120a1d5a5853fc57b4b4d4b5519d34fab26c7e1b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mozilla-services/syncserver/compare/1.8.0...1.9.0
https://github.com/mozilla-services/syncserver/compare/1.9.0...1.9.1
---
 pkgs/servers/syncserver/default.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/syncserver/default.nix b/pkgs/servers/syncserver/default.nix
index 24c093fde505..02b39fa31f80 100644
--- a/pkgs/servers/syncserver/default.nix
+++ b/pkgs/servers/syncserver/default.nix
@@ -14,27 +14,44 @@ let
           sha256 = "1vvymhf6ydc885ygqiqpa39xr9v302i1l6nzirjnczqy9llyqvpj";
         };
       });
+
+      pyramid = super.pyramid.overridePythonAttrs (oldAttrs: {
+        # Depends on webtest, which is not supported on Python 2.
+        checkInputs = [];
+        doCheck = false;
+      });
     };
   };
 
 # buildPythonPackage is necessary for syncserver to work with gunicorn or paster scripts
 in python.pkgs.buildPythonPackage rec {
   pname = "syncserver";
-  version = "1.8.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "mozilla-services";
     repo = "syncserver";
     rev = version;
-    sha256 = "0hxjns9hz7a8r87iqr1yfvny4vwj1rlhwcf8bh7j6lsf92mkmgy8";
+    sha256 = "0s13pbzjldpiyz6hgw5djwnwd8q7dai6c28vrb1vqanxhrfm1rwb";
   };
 
   # There are no tests
   doCheck = false;
 
   propagatedBuildInputs = with python.pkgs; [
-    cornice gunicorn pyramid requests simplejson sqlalchemy mozsvc tokenserver
-    serversyncstorage configparser
+    cornice
+    gunicorn
+    pyramid
+    requests
+    sqlalchemy
+    configparser
+    mozsvc
+    futures
+    soupsieve
+    umemcache
+    tokenserver
+    serversyncstorage
+    google-cloud-spanner
   ];
 
   meta = with lib; {
