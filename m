From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Sat, 11 Dec 2021 12:54:21 +0000
Message-ID: <146994.rc767151294@nixpkgs.nixlore.dev>
In-Reply-To: <146994.rc754286202@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.rc754286202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r767151294
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    click
> +    ruyaml
> +  ];
> +
> +  checkInputs = [
> +    pytest

Looks like that `pytest-xdist` is missing in `checkInputs`. `pytestFlagsArray = [ "-n" "$NIX_BUILD_CORES" ];` should help.
