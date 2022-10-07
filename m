From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyter_server: fix build on aarch64-darwin
Date: Fri, 07 Oct 2022 10:31:12 +0000
Message-ID: <194832.rc989942230@nixpkgs.nixlore.dev>
In-Reply-To: <194832.patch.cf1d068799ec@nixpkgs.nixlore.dev>
References: <194832@nixpkgs.nixlore.dev> <194832.patch.cf1d068799ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194832#discussion_r989942230
X-GitHub-Login: SuperSandro2000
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

This will likely not be updated and bit rot and also we usually only have on version in nixpkgs. Can we do that different?
