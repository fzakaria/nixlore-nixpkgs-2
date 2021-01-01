From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: fix tests
Date: Fri, 01 Jan 2021 00:29:13 +0000
Message-ID: <107872.rc550711279@nixpkgs.nixlore.dev>
In-Reply-To: <107872.rc550365511@nixpkgs.nixlore.dev>
References: <107872@nixpkgs.nixlore.dev> <107872.rc550365511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107872#discussion_r550711279
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -11,9 +11,17 @@ buildPythonPackage rec {
> [...]
> +  checkInputs = [ xvfb_run ];
> +
> +  checkPhase = ''
> +    xvfb-run -s '-screen 0 800x600x24' ${python3.interpreter} nix_run_setup test
> +  '';
> +
> +  # https://github.com/NixOS/nixpkgs/pull/107872#issuecomment-752175866
> +  doCheck = false;

Thanks lionello, I've [added that.](https://github.com/NixOS/nixpkgs/compare/8a3bf1a5e02250eca5e2b4329f50bdaa62af6cb7..2d091edabce03058078812a9cfb171b94614d122)
