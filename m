From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Sun, 06 Aug 2023 05:13:20 +0000
Message-ID: <245670.rc1285153732@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1285016714@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1285016714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285153732
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    pyupgrade = [ python3.pkgs.pyupgrade ];
> +    ruff = [ ruff ];
> +  };
> +
> +  propagatedBuildInputs =
> +    [
> +      # Based on https://github.com/nbQA-dev/nbQA/blob/1.7.0/setup.cfg#L31-L35
> +      python3.pkgs.autopep8

yes, that is because `nixpkgs` mainly uses `callPackage` pattern and usually dependencies are passed as arguments.

however in many cases such for python dependencies, often you have to get them from `pythonPackages`

`rg 'with python'`
 

use of `with` is discouraged only on top level ( eg `with pkgs; mkDerivation` ) when used in examples such as 
`
nativeBuildInputs  = with pkgs ; []
`

with only modifies scope of that list
