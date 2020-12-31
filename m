From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: fix tests
Date: Thu, 31 Dec 2020 00:38:33 +0000
Message-ID: <107872.rc550365511@nixpkgs.nixlore.dev>
In-Reply-To: <107872.patch.6d355e44f827@nixpkgs.nixlore.dev>
References: <107872@nixpkgs.nixlore.dev> <107872.patch.6d355e44f827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107872#discussion_r550365511
X-GitHub-Login: lionello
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

Could this be changed to `doCheck = stdenv.isLinux;` instead, if the failure only happens on Darwin?
