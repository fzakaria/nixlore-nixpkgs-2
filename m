From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.envisage: unbreak package by adding setuptools dependency
Date: Fri, 06 Aug 2021 20:00:07 +0000
Message-ID: <132919.rc684474880@nixpkgs.nixlore.dev>
In-Reply-To: <132919.patch.b2cbaa235e53@nixpkgs.nixlore.dev>
References: <132919@nixpkgs.nixlore.dev> <132919.patch.b2cbaa235e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132919#discussion_r684474880
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/envisage/default.nix b/pkgs/development/python-modules/envisage/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>      sha256 = "0zrxlq4v3091727vf10ngc8418sp26raxa8q83i4h0sydfkh2dic";
>    };
>  
> -  propagatedBuildInputs = [ traits apptools ];
> +  propagatedBuildInputs = [ traits apptools setuptools ];

A `pythonImportsCheck` would have caught this, do you mind adding one?

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
