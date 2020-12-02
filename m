From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lint: 0.35.1 -> 0.42.0
Date: Wed, 02 Dec 2020 20:21:37 +0000
Message-ID: <105658.rc534456507@nixpkgs.nixlore.dev>
In-Reply-To: <105658.rc534050263@nixpkgs.nixlore.dev>
References: <105658@nixpkgs.nixlore.dev> <105658.rc534050263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105658#discussion_r534456507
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

https://github.com/NixOS/nixpkgs/pull/105658/files#diff-ee6b773ddf3418a3eb1b48c3c80b07326ec36ed4258812381196e408123996c7R45-R59

This already exists. Is it turned off by `doCheck = false`?
