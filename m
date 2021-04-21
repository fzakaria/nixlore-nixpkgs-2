From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Wed, 21 Apr 2021 05:18:51 +0000
Message-ID: <119819.rc617206775@nixpkgs.nixlore.dev>
In-Reply-To: <119819.rc617174963@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev> <119819.rc617174963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#discussion_r617206775
X-GitHub-Login: jonringer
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

I don't have much will to fix it right now :(
