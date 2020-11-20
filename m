From: "Anton Plotnikov" <plotnikovanton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-sam-cli: 1.6.2 -> 1.11.0
Date: Fri, 20 Nov 2020 13:39:48 +0000
Message-ID: <104383.patch.80e40dd0a460@nixpkgs.nixlore.dev>
In-Reply-To: <104383@nixpkgs.nixlore.dev>
References: <104383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104383/commits/80e40dd0a460093e43167eb29ca70ad8f11ceefc
X-GitHub-Login: pltanton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation of change: current version is really outdated, many features
missed. In my case there was lack of HttpApi support for
`sam local-run-api`.
---
 pkgs/development/tools/aws-sam-cli/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index f123aa79a107..24c57c8f0365 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -8,18 +8,18 @@ let
   py = python.override {
     packageOverrides = self: super: {
       flask = super.flask.overridePythonAttrs (oldAttrs: rec {
-        version = "1.0.2";
+        version = "1.1.2";
         src = oldAttrs.src.override {
           inherit version;
-          sha256 = "0j6f4a9rpfh25k1gp7azqhnni4mb4fgy50jammgjgddw1l3w0w92";
+          sha256 = "0q3h295izcil7lswkzfnyg3k5gq4hpmqmpl6i7s5m1n9szi1myjf";
         };
       });
 
       cookiecutter = super.cookiecutter.overridePythonAttrs (oldAttrs: rec {
-        version = "1.6.0";
+        version = "1.7.2";
         src = oldAttrs.src.override {
           inherit version;
-          sha256 = "0glsvaz8igi2wy1hsnhm9fkn6560vdvdixzvkq6dn20z3hpaa5hk";
+          sha256 = "1b2xa5dypk1vf8aq599fd8zw4y0pwvq3hgl7ia8aiv8gg3ab5dpg";
         };
       });
     };
@@ -31,11 +31,11 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.6.2";
+  version = "1.11.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0scnymhhiiqrs2j0jaypxgq2wg1qf1w8f55qfay0b3nf51y6mh8y";
+    sha256 = "1drb8qcn30r44m0jy0y1nvhzxphn3qari5qwmsdb6wlkdppwxg3f";
   };
 
   # Tests are not included in the PyPI package
@@ -67,7 +67,7 @@ buildPythonApplication rec {
   # fix over-restrictive version bounds
   postPatch = ''
     substituteInPlace requirements/base.txt \
-      --replace "boto3~=1.14.0, >=1.14.23" "boto3~=1.14" \
+      --replace "boto3~=1.14.23" "boto3~=1.14" \
       --replace "docker~=4.2.0" "docker~=4.3.1" \
       --replace "jmespath~=0.9.5" "jmespath~=0.10.0" \
       --replace "python-dateutil~=2.6, <2.8.1" "python-dateutil~=2.6" \
