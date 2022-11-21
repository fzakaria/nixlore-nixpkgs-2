From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rsa: update and fix tests
Date: Mon, 21 Nov 2022 02:48:44 +0000
Message-ID: <201465.rc1027499108@nixpkgs.nixlore.dev>
In-Reply-To: <201465.rc1027395517@nixpkgs.nixlore.dev>
References: <201465@nixpkgs.nixlore.dev> <201465.rc1027395517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201465#discussion_r1027499108
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
> @@ -1,36 +1,49 @@
> [...]
> +  preCheck = ''
> +    sed -i '/addopts/d' tox.ini
>    '';
>  
> -  # No tests in archive
> -  doCheck = false;
> +  checkInputs = [
> +    mypy

Yes, it's possible. I disabled `tests/test_mypy.py`.
