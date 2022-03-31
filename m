From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pytest-xdist: add hook to add flags
Date: Thu, 31 Mar 2022 13:28:19 +0000
Message-ID: <166486.rc839605717@nixpkgs.nixlore.dev>
In-Reply-To: <166486.rc839364471@nixpkgs.nixlore.dev>
References: <166486@nixpkgs.nixlore.dev> <166486.rc839364471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166486#discussion_r839605717
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -25,9 +26,11 @@ buildPythonPackage rec {
>    buildInputs = [
>      pytest
>    ];
> -  checkInputs = [ pytestCheckHook filelock ];
> +  checkInputs = [ pytestCheckHook filelock pexpect ];
>    propagatedBuildInputs = [ execnet pytest-forked psutil ];
>  
> +  pytestFlagsArray = [ "-n $NIX_BUILD_CORES" "--forked" ]; # pytest can already use xdist at this point

just tested and yep its not used at this point



if i apply the following the build fails with
`python3.9-pytest-xdist> substitute(): ERROR: file '/nix/store/q4qj7q82vrxfwnmymyhdwxid0sr0rjnn-hook' does not exist`

```patch
diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
index 75fd066c76d..ae23bf3f31b 100644
--- a/pkgs/development/python-modules/pytest-xdist/default.nix
+++ b/pkgs/development/python-modules/pytest-xdist/default.nix
@@ -1,4 +1,5 @@
 { lib
+, makeSetupHook
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
@@ -12,6 +13,10 @@
 , pexpect
 }:
 
+let
+  setupHook' = makeSetupHook {} ./setup-hook.sh;
+in
+
 buildPythonPackage rec {
   pname = "pytest-xdist";
   version = "2.5.0";
@@ -26,11 +31,9 @@ buildPythonPackage rec {
   buildInputs = [
     pytest
   ];
-  checkInputs = [ pytestCheckHook filelock pexpect ];
+  checkInputs = [ pytestCheckHook filelock pexpect setupHook' ];
   propagatedBuildInputs = [ execnet pytest-forked psutil ];
 
-  pytestFlagsArray = [ "-n $NIX_BUILD_CORES" "--forked" ]; # pytest can already use xdist at this point
-
   # access file system
   disabledTests = [
     "test_distribution_rsyncdirs_example"
@@ -43,7 +46,7 @@ buildPythonPackage rec {
     "test_internal_errors_propagate_to_controller"
   ];
 
-  setupHook = ./setup-hook.sh;
+  setupHook = setupHook';
 
   meta = with lib; {
     description = "Pytest xdist plugin for distributed testing and loop-on-failing modes";
```
