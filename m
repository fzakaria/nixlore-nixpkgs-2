From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s3fs: fix dependencies
Date: Thu, 31 Dec 2020 17:20:53 +0000
Message-ID: <108059.rc550575403@nixpkgs.nixlore.dev>
In-Reply-To: <108059.patch.10c7ebc71893@nixpkgs.nixlore.dev>
References: <108059@nixpkgs.nixlore.dev> <108059.patch.10c7ebc71893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108059#discussion_r550575403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "18ql6k2j1839jf2rmmmm29v6fb7mr59l75z8nlf0sadmydy6r9al";
> +  };
> +
> +  propagatedBuildInputs = [ typing-extensions ];
> +  checkInputs = [ coverage toml mypy ];
> +
> +  checkPhase = ''
> +    make test

We only want to execute this command https://github.com/omnilib/aioitertools/blob/main/makefile#L30.
