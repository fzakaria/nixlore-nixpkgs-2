From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 18:51:08 +0000
Message-ID: <243459.rc1264045963@nixpkgs.nixlore.dev>
In-Reply-To: <243459@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264045963
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-hayfdcYAgIopfUiAR/AUWMuTzwpXvXuq6iPp9uhWN1M=";
> +  };
> +
> +  # Not using pythonRelaxDepsHook here, because it is not sufficient to make pytest happy

It has nothing to do with pytest. It just doesn't touch setup.py where `install_requires ` is specified.
With the next release I believe irrd will switch to pyproject.toml then the hook should work.
