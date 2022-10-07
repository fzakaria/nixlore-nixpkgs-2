From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyter_server: fix build on aarch64-darwin
Date: Fri, 07 Oct 2022 10:57:42 +0000
Message-ID: <194832.rc989961688@nixpkgs.nixlore.dev>
In-Reply-To: <194832.rc989942230@nixpkgs.nixlore.dev>
References: <194832@nixpkgs.nixlore.dev> <194832.rc989942230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194832#discussion_r989961688
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab_server/default.nix b/pkgs/development/python-modules/jupyterlab_server/default.nix
> @@ -52,6 +54,9 @@ buildPythonPackage rec {
>      rm -r tests/translations/
>    '';
>  
> +  # https://github.com/jupyterlab/jupyterlab_server/blob/v2.15.2/pyproject.toml#L61
> +  doCheck = openapi-core.version == "0.14.2";

We would have to put `doCheck = false;` until upstream fixes the tests then.
