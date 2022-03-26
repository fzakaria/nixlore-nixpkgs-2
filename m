From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nested-lookup: init at 0.2.23
Date: Sat, 26 Mar 2022 13:23:35 +0000
Message-ID: <165286.c1079693773@nixpkgs.nixlore.dev>
In-Reply-To: <165286@nixpkgs.nixlore.dev>
References: <165286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165286#issuecomment-1079693773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please apply the following patch to fix ofborg

```diff
diff --git a/pkgs/development/python-modules/nested-lookup/default.nix b/pkgs/development/python-modules/nested-lookup/default.nix
index fb25c5e4d65..7e56158ff14 100644
--- a/pkgs/development/python-modules/nested-lookup/default.nix
+++ b/pkgs/development/python-modules/nested-lookup/default.nix
@@ -1,8 +1,7 @@
 { buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , lib
-
-# pythonPackages
+, pytestCheckHook
 , six
 }:

@@ -10,15 +9,22 @@ buildPythonPackage rec {
   pname = "nested-lookup";
   version = "0.2.23";

-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-e4kAyOcG5PjDMJ694imxCfSHsVuajK4nuZAmrRHktkw=";
+  src = fetchFromGitHub {
+    owner = "russellballestrini";
+    repo = "nested-lookup";
+    # https://github.com/russellballestrini/nested-lookup/issues/47
+    rev = "c1b0421479efa378545bc71efa3b72882e8fec17";
+    sha256 = "sha256-jgfYLSsFLQSsOH4NzbDPKFIG+tWWZ1zTWcZEaX2lthg=";
   };

   propagatedBuildInputs = [
     six
   ];

+  checkInputs = [
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "nested_lookup" ];

   meta = with lib; {
 ```
