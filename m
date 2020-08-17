From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Mon, 17 Aug 2020 20:06:59 +0000
Message-ID: <95713.rc471746349@nixpkgs.nixlore.dev>
In-Reply-To: <95713.patch.c0f2898bb3ad@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev> <95713.patch.c0f2898bb3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#discussion_r471746349
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/retworkx/default.nix b/pkgs/development/python-modules/retworkx/default.nix
> @@ -1,62 +1,65 @@
>  { lib
> -, buildPythonPackage
> -, pythonOlder
> -, pythonAtLeast
> -, python
> +, rustPlatform
> +, python3

inside of a python package set, python will point to the correct interpreter version. python3 is likely to only be aliased to python38.
Causing issues for the python37 version
```suggestion
, python
```
