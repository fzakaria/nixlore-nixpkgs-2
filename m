From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.pkgs.wheel is out of date, and updating it requires bootstraping packaging?
Date: Sat, 05 Dec 2020 13:41:10 +0000
Message-ID: <105974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105974
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Maybe https://github.com/NixOS/nixpkgs/pull/105714 is relevant?

###### Project name
`nix search` name: python wheel

current version: 3.34.2
desired version: 3.35.0

###### Notify maintainers

@siriobalmelli

###### Note for maintainers

The new version requires `packaging` which makes the update fail due to infinite recursion. Here's my attempt:
```diff
diff --git i/pkgs/development/python-modules/wheel/default.nix w/pkgs/development/python-modules/wheel/default.nix
index fd93cbdcea3..b262de79490 100644
--- i/pkgs/development/python-modules/wheel/default.nix
+++ w/pkgs/development/python-modules/wheel/default.nix
@@ -3,24 +3,26 @@
 , fetchFromGitHub
 , bootstrapped-pip
 , setuptools
+, packaging
 }:
 
 buildPythonPackage rec {
   pname = "wheel";
-  version = "0.34.2";
+  version = "0.35.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = pname;
     rev = version;
-    sha256 = "1mwh35ycv07ajnpcjc4rjdmndh6nyg03gdgag5m8c2af7z1xlcmj";
+    sha256 = "+l5qqrtGLERxLKu7h5rFC0Tn33KwUTOogKBCLfwFsPw=";
     name = "${pname}-${version}-source";
   };
 
   nativeBuildInputs = [
     bootstrapped-pip
     setuptools
+    packaging
   ];
 
   # No tests in archive
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105974
