From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lint: 0.35.1 -> 0.42.0
Date: Fri, 11 Dec 2020 07:48:32 +0000
Message-ID: <105658.rc540751649@nixpkgs.nixlore.dev>
In-Reply-To: <105658.rc534050263@nixpkgs.nixlore.dev>
References: <105658@nixpkgs.nixlore.dev> <105658.rc534050263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105658#discussion_r540751649
X-GitHub-Login: SuperSandro2000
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

pythonImportsCheck is not turned of by doCheck and makes sure the package is at least importable and the requires modules are there.
