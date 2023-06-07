From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oauthlib: add some key reverse dependencies to passthru.tests
Date: Wed, 07 Jun 2023 22:05:01 +0000
Message-ID: <236536.patch.707e76729f31@nixpkgs.nixlore.dev>
In-Reply-To: <236536@nixpkgs.nixlore.dev>
References: <236536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236536/commits/707e76729f31b650cdd1b3c54b422ed3a97fdefa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9dee9b385872f633020bbcd32d6aea604eaebd3)
---
 .../python-modules/oauthlib/default.nix            | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/oauthlib/default.nix b/pkgs/development/python-modules/oauthlib/default.nix
index e1d6bbc13070..424e35c5d3a9 100644
--- a/pkgs/development/python-modules/oauthlib/default.nix
+++ b/pkgs/development/python-modules/oauthlib/default.nix
@@ -7,6 +7,12 @@
 , pyjwt
 , pytestCheckHook
 , pythonOlder
+
+# for passthru.tests
+, django-allauth
+, django-oauth-toolkit
+, google-auth-oauthlib
+, requests-oauthlib
 }:
 
 buildPythonPackage rec {
@@ -38,6 +44,14 @@ buildPythonPackage rec {
     "oauthlib"
   ];
 
+  passthru.tests = {
+    inherit
+      django-allauth
+      django-oauth-toolkit
+      google-auth-oauthlib
+      requests-oauthlib;
+  };
+
   meta = with lib; {
     description = "Generic, spec-compliant, thorough implementation of the OAuth request-signing logic";
     homepage = "https://github.com/idan/oauthlib";
