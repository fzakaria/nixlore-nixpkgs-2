From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sat, 02 Jul 2022 13:46:46 +0000
Message-ID: <179472.rc912364689@nixpkgs.nixlore.dev>
In-Reply-To: <179472.patch.aa5659c1a773@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.patch.aa5659c1a773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r912364689
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
> @@ -53,11 +54,13 @@ buildPythonPackage rec {
>  
>    checkPhase = ''
>      runHook preCheck
> -    export PATH="$PATH:${lib.getOutput "test" bluez}/test";
> +    ${if doCheck then ''export PATH="$PATH:${lib.getOutput "test" bluez}/test'' else ""}";

Something like the following (untested) will be even cleaner IMO:

```patch
diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
index e9e3d94327b..9e600ee9f19 100644
--- a/pkgs/development/libraries/polkit/default.nix
+++ b/pkgs/development/libraries/polkit/default.nix
@@ -99,8 +99,10 @@ stdenv.mkDerivation rec {
     rsync
     (python3.withPackages (pp: with pp; [
       dbus-python
-      # Avoid dependency cycle.
-      (python-dbusmock.override { doCheck = false; })
+      (python-dbusmock.overridePythonAttrs {
+        # Avoid dependency cycle.
+        doCheck = false;
+      })
     ]))
 
     # man pages
diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index ae5db2aebfe..871c25c4909 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -1,16 +1,22 @@
 { lib, buildPythonPackage, fetchFromGitHub, runtimeShell,
   nose, dbus, dbus-python, pygobject3,
   which, pyflakes, pycodestyle, bluez, networkmanager,
-  doCheck ? true
+  runCommand
 }:
 
+let
+  pbap-client = runCommand "pbap-client" { } ''
+    mkdir -p "$out/bin"
+    ln -s "${bluez.test}/test/pbap-client" "$out/bin/pbap-client"
+  '';
+in
 buildPythonPackage rec {
   pname = "python-dbusmock";
   version = "0.26.1";
 
   src = fetchFromGitHub {
     owner = "martinpitt";
-    repo = pname;
+    repo = "python-dbusmock";
     rev = version;
     sha256 = "sha256-kavbWMTgKU/rBIo7RMs9NkwReYQyEdeFwMBSzEM9wa0=";
   };
@@ -49,18 +55,17 @@ buildPythonPackage rec {
 
   checkInputs = [
     nose dbus dbus-python which pycodestyle pyflakes
-    pygobject3 bluez (lib.getOutput "test" bluez) networkmanager
+    pygobject3 bluez
+    pbap-client
+    networkmanager
   ];
 
   checkPhase = ''
     runHook preCheck
-    ${if doCheck then ''export PATH="$PATH:${lib.getOutput "test" bluez}/test'' else ""}";
     nosetests -v
     runHook postCheck
   '';
 
-  inherit doCheck;
-
   meta = with lib; {
     description = "Mock D-Bus objects for tests";
     homepage = "https://github.com/martinpitt/python-dbusmock";
```
