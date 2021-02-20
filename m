From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: 6.1.2 -> 6.2.2
Date: Sat, 20 Feb 2021 16:04:57 +0000
Message-ID: <113382.rc579674709@nixpkgs.nixlore.dev>
In-Reply-To: <113382.rc579615755@nixpkgs.nixlore.dev>
References: <113382@nixpkgs.nixlore.dev> <113382.rc579615755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113382#discussion_r579674709
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
> @@ -75,13 +75,12 @@ buildPythonPackage rec {
>      preDistPhases+=" pytestcachePhase"
>    '';
>  
> -  pythonImportsCheck = [
> -    "pytest"
> -  ];
> +  pythonImportsCheck = [ "pytest" ];

Expanding the list of import checks of doesn't make much sense as they will all fail if `pytest` can't be imported.

The "one item per line" doesn't correspond with other parts of the file (e.g. the `checkInputs` or the imports).

Reverted and implemented suggestions from `nixpkgs-hammering`.
