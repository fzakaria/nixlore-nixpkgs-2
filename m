From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: set mainProgram to pname by default
Date: Thu, 10 Jun 2021 18:45:17 +0000
Message-ID: <126407.rc649436790@nixpkgs.nixlore.dev>
In-Reply-To: <126407.patch.b59875ef23da@nixpkgs.nixlore.dev>
References: <126407@nixpkgs.nixlore.dev> <126407.patch.b59875ef23da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126407#discussion_r649436790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -176,6 +176,8 @@ let
>        # default to python's platforms
>        platforms = python.meta.platforms;
>        isBuildPythonPackage = python.meta.platforms;
> +    } // lib.optionalAttrs (attrs?pname) {

```suggestion
    } // lib.optionalAttrs (attrs ? pname) {
```
