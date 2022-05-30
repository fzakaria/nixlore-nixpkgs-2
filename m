From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 16:12:34 +0000
Message-ID: <175349.rc884967222@nixpkgs.nixlore.dev>
In-Reply-To: <175349.rc884367332@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.rc884367332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884967222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdx-truly-sane-lists/default.nix b/pkgs/development/python-modules/mdx-truly-sane-lists/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ markdown ];
> +
> +  pythonImportsCheck = [ "mdx_truly_sane_lists" ];
> +
> +  checkPhase = ''
> +    python mdx_truly_sane_lists/tests.py

Generally you want to use python.interpreter because that works with pypy, too.
