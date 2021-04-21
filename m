From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Wed, 21 Apr 2021 03:27:32 +0000
Message-ID: <119819.rc617174963@nixpkgs.nixlore.dev>
In-Reply-To: <119819.patch.f91b73708a6b@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev> <119819.patch.f91b73708a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#discussion_r617174963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
> @@ -28,8 +28,9 @@ buildPythonPackage rec {
>  
>    checkInputs = [ pytest typing-extensions ];
>  
> +  # mypy tests aren't passing with latest mypy
>    checkPhase = ''
> -    py.test .
> +    py.test . --ignore=tests/mypy
>    '';

This could be converted to pytestCheckHook.
