From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless: Allow passing extraPropagatedBuildInputs
Date: Sun, 04 Sep 2022 19:44:34 +0000
Message-ID: <189769.patch.fae3dd386225@nixpkgs.nixlore.dev>
In-Reply-To: <189769@nixpkgs.nixlore.dev>
References: <189769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189769/commits/fae3dd386225d6b1b491dcef3aacfd8a8d3c7adb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The paperless package exposes a PYTHONPATH via passthru, that is used
from its accompanying module. Using `overridePythonAttrs` it is not
possible to affect the passed PYTHONPATH to inject additional
dependencies.

My specific use case is to patch Django's settings.py with LDAP support
and propagate the `django-auth-ldap` package, which overall has a low
maintenance cost.
---
 pkgs/applications/office/paperless-ngx/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index a42ec844d115..5615523e48e5 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -12,6 +12,10 @@
 , unpaper
 , liberation_ttf
 , fetchFromGitHub
+
+# Allow propagating additional dependencies through an override with
+# the packages being considered in the PYTHONPATH exposed via passthru.
+, extraPropagatedBuildInputs ? ps: []
 }:
 
 let
@@ -157,7 +161,7 @@ python.pkgs.pythonPackages.buildPythonApplication rec {
     whitenoise
     whoosh
     zope_interface
-  ];
+  ] ++ (extraPropagatedBuildInputs python.pkgs);
 
   # paperless-ngx includes the bundled django-q version. This will
   # conflict with the tests and is not needed since we overrode the
