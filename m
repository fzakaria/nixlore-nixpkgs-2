From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: update buildPythonApplication example
Date: Sat, 11 Dec 2021 05:18:20 +0000
Message-ID: <150141.rc767091365@nixpkgs.nixlore.dev>
In-Reply-To: <150141.patch.d212f8f627df@nixpkgs.nixlore.dev>
References: <150141@nixpkgs.nixlore.dev> <150141.patch.d212f8f627df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150141#discussion_r767091365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -995,18 +995,18 @@ called with `callPackage` and passed `python` or `pythonPackages` (possibly
> [...]
> -  src = python3Packages.fetchPypi {
> +  src = python3.pkgs.fetchPypi {
>      inherit pname version;
>      sha256 = "035w8gqql36zlan0xjrzz9j4lh9hs0qrsgnbyw07qs7lnkvbdv9x";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [ tornado_4 python-daemon ];
> +  propagatedBuildInputs = with python3.pkgs; [ tornado_4 python-daemon ];

```suggestion
  propagatedBuildInputs = with python3.pkgs; [ tornado python-daemon ];
```
