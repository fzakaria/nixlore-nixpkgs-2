From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rsa: update and fix tests
Date: Mon, 21 Nov 2022 01:22:28 +0000
Message-ID: <201465.rc1027395517@nixpkgs.nixlore.dev>
In-Reply-To: <201465.patch.867c3f3cb63e@nixpkgs.nixlore.dev>
References: <201465@nixpkgs.nixlore.dev> <201465.patch.867c3f3cb63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201465#discussion_r1027395517
X-GitHub-Login: SuperSandro2000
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

Can we easily skip typechecks?
