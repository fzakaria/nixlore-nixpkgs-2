From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.werkzeug: add moto, sentry-sdk to passthru.tests
Date: Fri, 26 Aug 2022 13:35:27 +0000
Message-ID: <188397.patch.98877ad91cc9@nixpkgs.nixlore.dev>
In-Reply-To: <188397@nixpkgs.nixlore.dev>
References: <188397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188397/commits/98877ad91cc99b634aa8b9d5a619b7476a5d6f4d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/werkzeug/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index aaaecc6098fa..b77c4cf20df8 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -9,6 +9,8 @@
 , pytest-timeout
 , pytest-xprocess
 , pytestCheckHook
+# for passthru.tests
+, moto, sentry-sdk
 }:
 
 buildPythonPackage rec {
@@ -53,6 +55,10 @@ buildPythonPackage rec {
     "-m 'not filterwarnings'"
   ];
 
+  passthru.tests = {
+    inherit moto sentry-sdk;
+  };
+
   meta = with lib; {
     homepage = "https://palletsprojects.com/p/werkzeug/";
     description = "The comprehensive WSGI web application library";
