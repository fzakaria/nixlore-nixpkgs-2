From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: fix tests
Date: Fri, 01 Jan 2021 06:56:17 +0000
Message-ID: <107872.rc550739440@nixpkgs.nixlore.dev>
In-Reply-To: <107872.rc550714675@nixpkgs.nixlore.dev>
References: <107872@nixpkgs.nixlore.dev> <107872.rc550714675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107872#discussion_r550739440
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -11,9 +11,18 @@ buildPythonPackage rec {
> [...]
> +  checkPhase = ''
> +    xvfb-run -s '-screen 0 800x600x24' ${python3.interpreter} nix_run_setup test
> +  '';
> +
> +  # https://github.com/NixOS/nixpkgs/pull/107872#issuecomment-752175866
> +  doCheck = stdenv.isLinux;
> +  # The importsCheck seems to run the checkPhase, but still fails to init gtk?
> +  # pythonImportsCheck = [ "xdot" ];

Thanks, I've [removed those two lines.](https://github.com/NixOS/nixpkgs/compare/2d091edabce03058078812a9cfb171b94614d122..6d355e44f8274b8c0142d50bfdaec168db3ebd24)
