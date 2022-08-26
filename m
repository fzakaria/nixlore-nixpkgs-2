From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.flask: add key reverse dependencies
Date: Fri, 26 Aug 2022 09:17:27 +0000
Message-ID: <188377.patch.cf927c27fc84@nixpkgs.nixlore.dev>
In-Reply-To: <188377@nixpkgs.nixlore.dev>
References: <188377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188377/commits/cf927c27fc84886a1876af69263b1d8f241bf89a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
index 760c3ee671ae..556cbe5f3a31 100644
--- a/pkgs/development/python-modules/flask/default.nix
+++ b/pkgs/development/python-modules/flask/default.nix
@@ -10,6 +10,11 @@
 , werkzeug
 , pytestCheckHook
 , pythonOlder
+  # used in passthru.tests
+, flask-limiter
+, flask-restful
+, flask-restx
+, moto
 }:
 
 buildPythonPackage rec {
@@ -35,6 +40,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  passthru.tests = {
+    inherit flask-limiter flask-restful flask-restx moto;
+  };
+
   meta = with lib; {
     homepage = "https://flask.palletsprojects.com/";
     description = "The Python micro framework for building web applications";
