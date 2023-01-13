From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.graphite-web: remove whitenoise
Date: Fri, 13 Jan 2023 20:33:28 +0000
Message-ID: <210577.patch.760d26e16dc4@nixpkgs.nixlore.dev>
In-Reply-To: <210577@nixpkgs.nixlore.dev>
References: <210577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210577/commits/760d26e16dc42b02be93d09e33aa74085bf5a720
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whitenoise support is broken with whitenoise>=6.0, and this is
revealed when we enable the tests.

See https://github.com/graphite-project/graphite-web/issues/2735
---
 pkgs/development/python-modules/graphite-web/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index babecf674f26..63ddd906e16e 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -15,7 +15,6 @@
 , txamqp
 , urllib3
 , whisper
-, whitenoise
 }:
 
 buildPythonPackage rec {
@@ -57,7 +56,6 @@ buildPythonPackage rec {
     txamqp
     urllib3
     whisper
-    whitenoise
   ];
 
   postPatch = ''
