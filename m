From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pint: add missing dependencies
Date: Sun, 30 Aug 2020 00:37:53 +0000
Message-ID: <96628.rc479704792@nixpkgs.nixlore.dev>
In-Reply-To: <96628.patch.3fecd2e64bef@nixpkgs.nixlore.dev>
References: <96628@nixpkgs.nixlore.dev> <96628.patch.3fecd2e64bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96628#discussion_r479704792
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
> @@ -25,8 +25,10 @@ buildPythonPackage rec {
>    disabled = pythonOlder "3.6";
>  
>    propagatedBuildInputs = [
> +    importlib-metadata
> +    packaging
>      setuptools_scm

should be:
```suggestion
  nativeBuildInputs = [ setuptools_scm ];
  
  propagatedBuildInputs = [ packaging ]
    ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
```
if that doesn't work, then upstream has mispackaged this.
