From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sslyze: 3.1.0 -> 4.1.0
Date: Sat, 08 May 2021 10:38:36 +0000
Message-ID: <122175.rc628734426@nixpkgs.nixlore.dev>
In-Reply-To: <122175.patch.fd6e2fac12ac@nixpkgs.nixlore.dev>
References: <122175@nixpkgs.nixlore.dev> <122175.patch.fd6e2fac12ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122175#discussion_r628734426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/default.nix b/pkgs/development/python-modules/nassl/default.nix
> @@ -108,6 +114,10 @@ buildPythonPackage rec {
>      invoke package.wheel
>    '';
>  
> +  doCheck = true;
> +
> +  pythonImportsCheck = [ "nassl" ];
> +
>    checkInputs = [ pytestCheckHook ];

This doesn't make sense combined with `checkPhase`. Use `pytestFlagsArray`.
