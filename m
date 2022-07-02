From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sat, 02 Jul 2022 13:31:42 +0000
Message-ID: <179472.rc912363381@nixpkgs.nixlore.dev>
In-Reply-To: <179472.patch.aa5659c1a773@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.patch.aa5659c1a773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r912363381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
> @@ -1,6 +1,7 @@
>  { lib, buildPythonPackage, fetchFromGitHub, runtimeShell,
>    nose, dbus, dbus-python, pygobject3,
> -  which, pyflakes, pycodestyle, bluez, networkmanager
> +  which, pyflakes, pycodestyle, bluez, networkmanager,
> +  doCheck ? true

I am not really fond of adding more control flags as parameters. I would prefer relying on https://github.com/NixOS/nixpkgs/pull/119942, if it works with `buildPythonPackage`.

**Edit:** looks like it does not work:

Patch I tried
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
index ae5db2aebfe..81a0aa246fd 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -1,17 +1,16 @@
 { lib, buildPythonPackage, fetchFromGitHub, runtimeShell,
   nose, dbus, dbus-python, pygobject3,
   which, pyflakes, pycodestyle, bluez, networkmanager,
-  doCheck ? true
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-dbusmock";
   version = "0.26.1";
 
   src = fetchFromGitHub {
     owner = "martinpitt";
-    repo = pname;
-    rev = version;
+    repo = "python-dbusmock";
+    rev = finalAttrs.version;
     sha256 = "sha256-kavbWMTgKU/rBIo7RMs9NkwReYQyEdeFwMBSzEM9wa0=";
   };
 
@@ -54,13 +53,11 @@ buildPythonPackage rec {
 
   checkPhase = ''
     runHook preCheck
-    ${if doCheck then ''export PATH="$PATH:${lib.getOutput "test" bluez}/test'' else ""}";
+    ${if finalAttrs.doCheck then ''export PATH="$PATH:${lib.getOutput "test" bluez}/test'' else ""}";
     nosetests -v
     runHook postCheck
   '';
 
-  inherit doCheck;
-
   meta = with lib; {
     description = "Mock D-Bus objects for tests";
     homepage = "https://github.com/martinpitt/python-dbusmock";
@@ -68,4 +65,4 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ callahad ];
     platforms = platforms.linux;
   };
-}
+})
```
