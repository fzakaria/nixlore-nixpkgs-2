From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.astropy: unbreak multiple modules
Date: Fri, 30 Apr 2021 12:43:06 +0000
Message-ID: <120874.rc623847222@nixpkgs.nixlore.dev>
In-Reply-To: <120874.patch.928d3fc2fb2c@nixpkgs.nixlore.dev>
References: <120874@nixpkgs.nixlore.dev> <120874.patch.928d3fc2fb2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120874#discussion_r623847222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-doctestplus/default.nix b/pkgs/development/python-modules/pytest-doctestplus/default.nix
> @@ -17,7 +18,10 @@ buildPythonPackage rec {
>      sha256 = "6fe747418461d7b202824a3486ba8f4fa17a9bd0b1eddc743ba1d6d87f03391a";
>    };
>  
> -  buildInputs = [ pytest ];
> +  nativeBuildInputs = [
> +    pytest

pytest goes into buildInputs.

Also this package could be switched to pytestCheckHook.
