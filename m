From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Thu, 08 Jun 2023 10:23:11 +0000
Message-ID: <235466.rc1222824027@nixpkgs.nixlore.dev>
In-Reply-To: <235466.patch.f3dde5bf8cbd@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev> <235466.patch.f3dde5bf8cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#discussion_r1222824027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
> @@ -1,41 +1,28 @@
> [...]
> -    )
> -    common.submodules)) + ''
> -    cd cli
> -  '';
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/33/c5/c236d76a2b7501355e4957440b15aeb6c375b58bd1adb6ed5af16585cad1/semgrep-1.24.1-cp37.cp38.cp39.py37.py38.py39-none-any.whl";
> +    hash = "sha256-qpBchqKJBJcg3uHLuTnF3y9yzAb5yKI2Vm927WgzQQI=";
> +  };

Should be in the ballpark area of the patch below. At least that is the correct way to construct the filename, but I think `dist` is off and I'm not sure how to discover it.

```patch
diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
index bb33fd046b3b..d38f4f0768eb 100644
--- a/pkgs/tools/security/semgrep/default.nix
+++ b/pkgs/tools/security/semgrep/default.nix
@@ -1,25 +1,26 @@
 { lib
-, fetchFromGitHub
+, fetchPypi
 , python
 , buildPythonApplication
 , pythonPackages
 , pythonRelaxDepsHook
-, fetchurl
 , pythonOlder
 }:
 
 buildPythonApplication rec {
   pname = "semgrep";
-  version = "1.24.1";
+  version = "1.25.0";
   # need to fetch the wheel as semgrep-core is no longer published
   # each release by r2c, and ocaml/opam isn't particularly easy in nixpkgs,
   # especially with as many dependencies as semgrep-core needs.
   format = "wheel";
   disabled = pythonOlder "3.7";
 
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/33/c5/c236d76a2b7501355e4957440b15aeb6c375b58bd1adb6ed5af16585cad1/semgrep-1.24.1-cp37.cp38.cp39.py37.py38.py39-none-any.whl";
-    hash = "sha256-qpBchqKJBJcg3uHLuTnF3y9yzAb5yKI2Vm927WgzQQI=";
+  src = fetchPypi {
+    inherit pname version format;
+    dist = "py3";
+    python = "cp37.cp38.cp39.py37.py38.py39";
+    hash = "";
   };
 
   nativeBuildInputs = [ pythonRelaxDepsHook ];
