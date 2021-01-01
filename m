From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lint: 0.35.1 -> 0.42.0
Date: Fri, 01 Jan 2021 07:50:55 +0000
Message-ID: <105658.rc550743145@nixpkgs.nixlore.dev>
In-Reply-To: <105658.rc550701419@nixpkgs.nixlore.dev>
References: <105658@nixpkgs.nixlore.dev> <105658.rc550701419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105658#discussion_r550743145
X-GitHub-Login: endgame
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
> +  doCheck = false;

No. `pythonImportsCheck` already exists in this file: https://github.com/NixOS/nixpkgs/blob/a2afcdc3192a4225be35af8b87c6329f36199c13/pkgs/development/python-modules/cfn-lint/default.nix#L45-L59
