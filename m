From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nbsphinx: 0.8.0 -> 0.8.1
Date: Fri, 05 Feb 2021 17:38:54 +0000
Message-ID: <112056.rc571137537@nixpkgs.nixlore.dev>
In-Reply-To: <112056.patch.950b1fb521f3@nixpkgs.nixlore.dev>
References: <112056@nixpkgs.nixlore.dev> <112056.patch.950b1fb521f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112056#discussion_r571137537
X-GitHub-Login: SuperSandro2000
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

Please use pytestCheckHook.
