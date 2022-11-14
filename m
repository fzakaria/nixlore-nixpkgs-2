From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80.packages.php-parallel-lint: Fix build
Date: Mon, 14 Nov 2022 20:29:44 +0000
Message-ID: <201072.c1314341566@nixpkgs.nixlore.dev>
In-Reply-To: <201072@nixpkgs.nixlore.dev>
References: <201072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201072#issuecomment-1314341566
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar May I propose this instead, I jumped the gun a bit with the build failure of php-parallel-lint.

However, the entire `box` package is broken on `php80` so what about this:
```diff
diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
index 0ba58139710..1fd52599253 100644
--- a/pkgs/development/php-packages/box/default.nix
+++ b/pkgs/development/php-packages/box/default.nix
@@ -1,14 +1,24 @@
 { mkDerivation, fetchurl, makeWrapper, lib, php }:
 let
   pname = "box";
-  version = "4.1.0";
+
+  # If we're building on PHP older than 8.1, we have to stick to an
+  # older PHP version.
+  versionData = if (lib.versionOlder php.version "8.1") then {
+    version = "3.16.0";
+    sha256 = "sha256-9QjijzCdfpWjGb3NXxPc+7GOuRy3psrJtpvHeZ14vfk=";
+  } else {
+    version = "4.1.0";
+    sha256 = "sha256-DtrTsCocCpLngiEPrKBrFeU+OnND8AoI83g+Y7+zHzs=";
+  };
 in
 mkDerivation {
-  inherit pname version;
+  inherit pname;
+  inherit (versionData) version;

   src = fetchurl {
-    url = "https://github.com/box-project/box/releases/download/${version}/box.phar";
-    sha256 = "sha256-DtrTsCocCpLngiEPrKBrFeU+OnND8AoI83g+Y7+zHzs=";
+    url = "https://github.com/box-project/box/releases/download/${versionData.version}/box.phar";
+    inherit (versionData) sha256;
   };

   dontUnpack = true;
diff --git a/pkgs/development/php-packages/php-parallel-lint/default.nix b/pkgs/development/php-packages/php-parallel-lint/default.nix
index 1d7c23337c6..7fe27846748 100644
--- a/pkgs/development/php-packages/php-parallel-lint/default.nix
+++ b/pkgs/development/php-packages/php-parallel-lint/default.nix
@@ -36,7 +36,6 @@ mkDerivation {
   '';

   meta = with lib; {
-    broken = lib.versionOlder php.version "8.1"; # Broken on PHP older than 8.1.
     description = "Tool to check syntax of PHP files faster than serial check with fancier output";
     license = licenses.bsd2;
     homepage = "https://github.com/php-parallel-lint/PHP-Parallel-Lint";
```
