From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nbsphinx: 0.8.0 -> 0.8.1
Date: Fri, 05 Feb 2021 17:39:46 +0000
Message-ID: <112056.rc571138096@nixpkgs.nixlore.dev>
In-Reply-To: <112056.rc571137537@nixpkgs.nixlore.dev>
References: <112056@nixpkgs.nixlore.dev> <112056.rc571137537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112056#discussion_r571138096
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconflux/default.nix b/pkgs/development/python-modules/nbconflux/default.nix
> @@ -17,7 +25,7 @@ buildPythonPackage rec {
>    checkInputs = [ pytest responses ];
>  
>    checkPhase = ''
> -    pytest tests
> +    JUPYTER_PATH=${nbconvert}/share/jupyter pytest tests -k 'not (test_post_to_confluence or test_optional_components)'

~I can't get this env variable set during pytestCheckHook, and it fails without the env variable.~ Nevermind
