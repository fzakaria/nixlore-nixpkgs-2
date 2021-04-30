From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trash-cli: 0.20.12.26 -> 0.21.4.18
Date: Fri, 30 Apr 2021 11:56:03 +0000
Message-ID: <121196.rc623820590@nixpkgs.nixlore.dev>
In-Reply-To: <121196.rc623415740@nixpkgs.nixlore.dev>
References: <121196@nixpkgs.nixlore.dev> <121196.rc623415740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121196#discussion_r623820590
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
> @@ -2,22 +2,27 @@
> [...]
> +    pytest
>    ];
> -  checkPhase = "nosetests";
> +
> +  # Run tests, skipping `test_user_specified` since its result depends on the
> +  # mount path.
> +  checkPhase = ''
> +    pytest -k 'not test_user_specified'

Neat! Will keep that in mind for the next time I update the package.
