From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 04 Jul 2023 14:13:21 +0000
Message-ID: <240183.rc1252084519@nixpkgs.nixlore.dev>
In-Reply-To: <240183.rc1250904144@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.rc1250904144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1252084519
X-GitHub-Login: natsukium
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

It seems that this is a fairly rare case where pytestCheckHook does not work due to Python's complex import system.
