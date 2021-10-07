From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Thu, 07 Oct 2021 20:28:14 +0000
Message-ID: <140627.rc724508903@nixpkgs.nixlore.dev>
In-Reply-To: <140627.rc724458103@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.rc724458103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r724508903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/license-expression/default.nix b/pkgs/development/python-modules/license-expression/default.nix
> @@ -1,25 +1,37 @@
> [...]
> +    sha256 = "sha256-hwfYKKalo8WYFwPCsRRXNz+/F8/42PXA8jxbIQjJH/g=";
>    };
> -  postPatch = "patchShebangs ./configure";
>  
> -  propagatedBuildInputs = [ boolean-py ];
> +  dontConfigure = true;
> +
> +  buildInputs = [

```diff
diff --git a/pkgs/development/python-modules/license-expression/default.nix b/pkgs/development/python-modules/license-expression/default.nix
index f8bd045bfce..1a08f078aaa 100644
--- a/pkgs/development/python-modules/license-expression/default.nix
+++ b/pkgs/development/python-modules/license-expression/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {

dontConfigure = true;

-  buildInputs = [
+  nativeBuildInputs = [
setuptools-scm
];

```
```ShellSession
$ nix-build -A python3Packages.license-expression
/nix/store/h581fgn3k6yzja4m1ypbwqz7kvxhs8wp-python3.9-license-expression-21.6.14
```
