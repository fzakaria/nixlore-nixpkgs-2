From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Mon, 31 Aug 2020 23:25:51 +0000
Message-ID: <96873.rc480470596@nixpkgs.nixlore.dev>
In-Reply-To: <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r480470596
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -10,6 +10,8 @@ buildPythonPackage rec {
>      extension = "zip";
>    };
>  
> +  propagatedBuildInputs = [ tkinter ];
> +

`pythonImportsCheck` probably would have caught this

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
