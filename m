From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Wed, 05 Jul 2023 12:17:36 +0000
Message-ID: <240183.rc1253021770@nixpkgs.nixlore.dev>
In-Reply-To: <240183.rc1250904144@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.rc1250904144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1253021770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msprime/default.nix b/pkgs/development/python-modules/msprime/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # avoid adding the current directory to sys.path
> +    # https://docs.pytest.org/en/7.1.x/explanation/pythonpath.html#invoking-pytest-versus-python-m-pytest
> +    pytest -v --import-mode append \

pytestCheckHook is just some shell scripting around pytest. It should really work with this, this is more about making the ignores below easier to manage.
