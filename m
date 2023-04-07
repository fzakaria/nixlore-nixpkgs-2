From: "Dennis" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.django-phonenumber-field: add optional-dependencies, move babel to tests
Date: Fri, 07 Apr 2023 17:36:32 +0000
Message-ID: <225188.patch.373e52bcfe59@nixpkgs.nixlore.dev>
In-Reply-To: <225188@nixpkgs.nixlore.dev>
References: <225188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225188/commits/373e52bcfe59d8d1aef4ec72c184930a81605e45
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

babel is optional
---
 .../python-modules/django-phonenumber-field/default.nix  | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
index e056b32426b2..e646d69303f6 100644
--- a/pkgs/development/python-modules/django-phonenumber-field/default.nix
+++ b/pkgs/development/python-modules/django-phonenumber-field/default.nix
@@ -32,11 +32,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     django
-    phonenumbers
-    babel
-  ];
+  ] ++ passthru.optional-dependencies.phonenumbers;
 
   nativeCheckInputs = [
+    babel
     djangorestframework
   ];
 
@@ -48,6 +47,10 @@ buildPythonPackage rec {
     ${python.interpreter} -m django test --settings tests.settings
   '';
 
+  passthru.optional-dependencies = {
+    phonenumbers = [ phonenumbers ];
+  };
+
   meta = with lib; {
     description = "A django model and form field for normalised phone numbers using python-phonenumbers";
     homepage = "https://github.com/stefanfoulis/django-phonenumber-field/";
