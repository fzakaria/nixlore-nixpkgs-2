From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 01:55:35 +0000
Message-ID: <175349.rc884366295@nixpkgs.nixlore.dev>
In-Reply-To: <175349.patch.d65f2b385a52@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.patch.d65f2b385a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884366295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -43,6 +69,18 @@ buildPythonPackage rec {
> [...]
>  
> +  # Must include current directory into PYTHONPATH, since documentation
> +  # building process expects "import pydantic" to work.
> +  preBuild = ''
> +    PYTHONPATH=$PWD:$PYTHONPATH make docs
> +  '';
> +
> +  # Layout documentation in same way as "sphinxHook" does.

Why is sphinxHook doing that?
