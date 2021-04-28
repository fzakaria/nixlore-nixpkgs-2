From: "critbase" <12738442+critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djangorestframework-jwt: fix building error
Date: Wed, 28 Apr 2021 00:01:16 +0000
Message-ID: <120957.patch.1c4234f3809a@nixpkgs.nixlore.dev>
In-Reply-To: <120957@nixpkgs.nixlore.dev>
References: <120957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120957/commits/1c4234f3809a04df101d9e5ea149b013787f4b59
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package depends on an older version of 'pyjwt' than is packaged in
nixpkgs.
---
 .../djangorestframework-jwt/default.nix            | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/djangorestframework-jwt/default.nix b/pkgs/development/python-modules/djangorestframework-jwt/default.nix
index 643218242d79..21f08e30814e 100644
--- a/pkgs/development/python-modules/djangorestframework-jwt/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-jwt/default.nix
@@ -6,6 +6,18 @@
 , buildPythonPackage
 }:
 
+let
+
+  pyjwt' = pyjwt.overridePythonAttrs (oldAttrs: rec {
+    version = "1.7.1";
+    src = oldAttrs.src.override {
+      inherit version;
+      sha256 = "jVmpdvt3Pz5qOchWNjV8Tw4kJwc5TK2t2YFPXLqiDpY=";
+    };
+  });
+
+in
+
 buildPythonPackage rec {
   pname = "djangorestframework-jwt";
   version = "1.11.0";
@@ -15,7 +27,7 @@ buildPythonPackage rec {
     sha256 = "19rng6v1sw14mbjp5cplnrgxjnhlj8faalfw02iihi9s5w1k7zjy";
   };
 
-  propagatedBuildInputs = [ pyjwt django djangorestframework ];
+  propagatedBuildInputs = [ pyjwt' django djangorestframework ];
 
   # ./runtests.py fails because the project must be tested against a django
   # installation, there are missing database tables for User, that don't exist.
