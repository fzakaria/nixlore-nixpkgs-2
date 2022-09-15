From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oauthlib: add some key reverse dependencies to passthru.tests
Date: Thu, 15 Sep 2022 22:29:59 +0000
Message-ID: <191404.patch.f9dee9b38587@nixpkgs.nixlore.dev>
In-Reply-To: <191404@nixpkgs.nixlore.dev>
References: <191404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191404/commits/f9dee9b385872f633020bbcd32d6aea604eaebd3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
