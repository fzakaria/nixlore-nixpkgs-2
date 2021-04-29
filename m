From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trash-cli: 0.20.12.26 -> 0.21.4.18
Date: Thu, 29 Apr 2021 21:29:45 +0000
Message-ID: <121196.rc623415740@nixpkgs.nixlore.dev>
In-Reply-To: <121196.patch.0a824fe8ba3c@nixpkgs.nixlore.dev>
References: <121196@nixpkgs.nixlore.dev> <121196.patch.0a824fe8ba3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121196#discussion_r623415740
X-GitHub-Login: SuperSandro2000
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

Nowdays it is more common to use pytestCheckHook which allows to easily disable tests without knowing the exact semantics of -k.
