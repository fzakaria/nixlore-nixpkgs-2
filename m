From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hypercorn: init at 0.11.2
Date: Fri, 21 May 2021 23:37:01 +0000
Message-ID: <123905.rc637298506@nixpkgs.nixlore.dev>
In-Reply-To: <123905.patch.c94fef009b26@nixpkgs.nixlore.dev>
References: <123905@nixpkgs.nixlore.dev> <123905.patch.c94fef009b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123905#discussion_r637298506
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pytest
> +    pytest-asyncio
> +    pytest-cov
> +    pytest-sugar
> +    pytest-trio
> +    ];
> +
> +  checkPhase = "pytest";

Would you please use `pytestCheckHook` instead? This is a bit more nix friendly, and also ensures that tests are run as part of a build.

More information can be found on the [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) section of the manual.
