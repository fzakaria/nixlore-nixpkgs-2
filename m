From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.1.0 -> 9.1.1
Date: Fri, 02 Dec 2022 17:43:41 +0000
Message-ID: <204148.c1335583514@nixpkgs.nixlore.dev>
In-Reply-To: <204148@nixpkgs.nixlore.dev>
References: <204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204148#issuecomment-1335583514
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wrote simple package test

```
diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index 87736e1e..96479d88 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -5,6 +5,7 @@
 , cmake
 , pkg-config
 , buildPackages
+, callPackage
 , sqlite
 , libtiff
 , curl
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {

   passthru.tests = {
     python = python3.pkgs.pyproj;
+    proj = callPackage ./tests.nix { };
   };

   meta = with lib; {
diff --git a/pkgs/development/libraries/proj/tests.nix b/pkgs/development/libraries/proj/tests.nix
new file mode 100644
index 00000000..38126f06
--- /dev/null
+++ b/pkgs/development/libraries/proj/tests.nix
@@ -0,0 +1,11 @@
+{ runCommand, proj }:
+
+let
+  inherit (proj) pname;
+in
+runCommand "${pname}-tests" { meta.timeout = 60; }
+  ''
+    ${proj}/bin/projinfo EPSG:4326 \
+      | grep '+proj=longlat +datum=WGS84 +no_defs +type=crs'
+    touch $out
+  ''
```

Does it make a sense to add it ?
