From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: 1.13.0 -> 1.14.0
Date: Mon, 24 Apr 2023 20:20:40 +0000
Message-ID: <228011.patch.7ab531a186a6@nixpkgs.nixlore.dev>
In-Reply-To: <228011@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011/commits/7ab531a186a683c1d758563cb2aba3f422e110e1
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most notably: Multi user permission support. Plethora of various small
to medium size changes to various parts:
https://github.com/paperless-ngx/paperless-ngx/releases/tag/v1.14.0
---
 .../office/paperless-ngx/default.nix          | 23 +++++++------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index e2a977cb5407..f836627bb5e1 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "1.13.0";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     rev = "refs/tags/v${version}";
-    hash = "sha256-aIJWEZD98tjfNDQjQfxRR1kOJ4P/fxZP8sw1dKy7apw=";
+    hash = "sha256-O1Miy0GV34YbE1UrLUWZsatpWyfzFLGvX6fQUJnwbuE=";
   };
 
   # Use specific package versions required by paperless-ngx
@@ -39,18 +39,6 @@ let
         };
       });
 
-      # downgrade redis due to https://github.com/paperless-ngx/paperless-ngx/pull/1802
-      # and https://github.com/django/channels_redis/issues/332
-      channels-redis = super.channels-redis.overridePythonAttrs (oldAttrs: rec {
-        version = "3.4.1";
-        src = fetchFromGitHub {
-          owner = "django";
-          repo = "channels_redis";
-          rev = version;
-          hash = "sha256-ZQSsE3pkM+nfDhWutNuupcyC5MDikUu6zU4u7Im6bRQ=";
-        };
-      });
-
       channels = super.channels.overridePythonAttrs (oldAttrs: rec {
         version = "3.0.5";
         pname = "channels";
@@ -74,6 +62,7 @@ let
           hash = "sha256-KWkMV4L7bA2Eo/u4GGif6lmDNrZAzvYyDiyzyWt9LeI=";
         };
       });
+
     };
   };
 
@@ -93,7 +82,7 @@ let
     pname = "paperless-ngx-frontend";
     inherit version src;
 
-    npmDepsHash = "sha256-es9x7KR5S7E8KjYWq8ie/EwlAy6zrDvySYQi1vy08Wc=";
+    npmDepsHash = "sha256-wUlybMxnXLNmeu2z+RFFOHVEhH12XD3ZfMo5K+HSBpY=";
 
     nativeBuildInputs = [
       python3
@@ -160,7 +149,10 @@ python.pkgs.buildPythonApplication rec {
     django-compression-middleware
     django-extensions
     django-filter
+    django-guardian
+    django-ipware
     django
+    djangorestframework-guardian2
     djangorestframework
     filelock
     gunicorn
@@ -237,6 +229,7 @@ python.pkgs.buildPythonApplication rec {
     whoosh
     zipp
     zope_interface
+    zxing_cpp
   ]
   ++ redis.optional-dependencies.hiredis
   ++ twisted.optional-dependencies.tls
