From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.2 -> 3.3.1
Date: Wed, 01 Jul 2020 14:53:12 +0000
Message-ID: <91926.rc448420371@nixpkgs.nixlore.dev>
In-Reply-To: <91926.rc448370097@nixpkgs.nixlore.dev>
References: <91926@nixpkgs.nixlore.dev> <91926.rc448370097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91926#discussion_r448420371
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -1,14 +1,15 @@
> -{ lib, buildPythonPackage, fetchFromGitHub }:
> +{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder }:
>  
>  buildPythonPackage rec {
>    pname = "pywebview";
> -  version = "3.2";
> +  version = "3.3.1";
> +  disabled = pythonOlder "3.7";

I was trying to look up some example code I had with a python application that did that, but I can't find it right now. Here's it from memory as best as I can...

```nix
{..., wrapQtAppsHook}:

buildPythonApplication{

  preFixup = ''
    for $file in $out/bin/* do
      wrapQtApp $file # NOTE: maybe add something like --prefix PYTHONPATH : $out/${python.sitePackages}?? Can't remember...
    done  
  '';
}
```
