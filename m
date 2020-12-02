From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lint: 0.35.1 -> 0.42.0
Date: Wed, 02 Dec 2020 15:42:56 +0000
Message-ID: <105658.rc534268887@nixpkgs.nixlore.dev>
In-Reply-To: <105658.rc534050263@nixpkgs.nixlore.dev>
References: <105658@nixpkgs.nixlore.dev> <105658.rc534050263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105658#discussion_r534268887
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
> @@ -64,8 +58,8 @@ buildPythonPackage rec {
>      "cfnlint.transform"
>    ];
>  
> -  checkInputs = [ pytestCheckHook mock pydot ];
> -  preCheck = "export PATH=$out/bin:$PATH";
> +  # checkPhase collects 0 tests, then fails after running the empty test suite.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
