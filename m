From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flask-swagger-ui: add pythonImportsCheck
Date: Wed, 25 May 2022 16:30:55 +0000
Message-ID: <174545.patch.1ddddda38db2@nixpkgs.nixlore.dev>
In-Reply-To: <174545@nixpkgs.nixlore.dev>
References: <174545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174545/commits/1ddddda38db2f1326a9aa427361a5afc432e5cd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-swagger-ui/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/flask-swagger-ui/default.nix b/pkgs/development/python-modules/flask-swagger-ui/default.nix
index e68f69e248e5..1ec973a6ddb9 100644
--- a/pkgs/development/python-modules/flask-swagger-ui/default.nix
+++ b/pkgs/development/python-modules/flask-swagger-ui/default.nix
@@ -4,6 +4,8 @@ buildPythonPackage rec {
   pname = "flask-swagger-ui";
   version = "4.11.1";
 
+  format = "setuptools";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-o3AZmngNZ4sy448b4Q1Nge+g7mPp/i+3Zv8aS2w32sg=";
@@ -15,6 +17,8 @@ buildPythonPackage rec {
     flask
   ];
 
+  pythonImportsCheck = [ "flask_swagger_ui" ];
+
   meta = with lib; {
     homepage = "https://github.com/sveint/flask-swagger-ui";
     license = licenses.mit;
