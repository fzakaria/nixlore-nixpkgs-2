From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: fix tests
Date: Fri, 01 Jan 2021 01:08:40 +0000
Message-ID: <107872.rc550714675@nixpkgs.nixlore.dev>
In-Reply-To: <107872.patch.6d355e44f827@nixpkgs.nixlore.dev>
References: <107872@nixpkgs.nixlore.dev> <107872.patch.6d355e44f827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107872#discussion_r550714675
X-GitHub-Login: SuperSandro2000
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

The comment is wrong. the importsCheck does something similar to: ``python -c "import xdot"``.

```suggestion
```
