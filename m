From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: Support automatic classifier
Date: Thu, 29 Dec 2022 18:19:18 +0000
Message-ID: <208261.patch.1d87e535804a@nixpkgs.nixlore.dev>
In-Reply-To: <208261@nixpkgs.nixlore.dev>
References: <208261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208261/commits/1d87e535804a9a0d6c8b0389807b3588c87bccb3
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nltk` was added as a dependency in 1.10[^1] but was not added in #206835.
The patch from upstream is applied to allow for proper passing of the
nltk data (due to restricted networking the automatic download of this
data at runtime would fail).

[^1]: https://github.com/paperless-ngx/paperless-ngx/commit/d856e480455f611c0094179a8e0441144816de53
---
 pkgs/applications/office/paperless-ngx/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index eaad04c64f6f..586c3956b83c 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -12,6 +12,7 @@
 , unpaper
 , liberation_ttf
 , fetchFromGitHub
+, fetchpatch
 }:
 
 let
@@ -136,6 +137,7 @@ python.pkgs.pythonPackages.buildPythonApplication rec {
     langdetect
     lxml
     msgpack
+    nltk
     numpy
     ocrmypdf
     pathvalidate
@@ -193,6 +195,14 @@ python.pkgs.pythonPackages.buildPythonApplication rec {
     ${python.interpreter} -OO -m compileall src
   '';
 
+  patches = [
+    (fetchpatch {
+      name = "Bakes-the-NLTK-data-into-the-image-60mb.patch";
+      url = "https://github.com/paperless-ngx/paperless-ngx/commit/8da3ae2c539266d96c8885964f07bf34c69d73c4.patch";
+      hash = "sha256-MFOAfZkcyx0teLvGZ9lrG5YlroYljv6GgAlCoaH8S/A=";
+    })
+  ];
+
   installPhase = ''
     mkdir -p $out/lib
     cp -r . $out/lib/paperless-ngx
