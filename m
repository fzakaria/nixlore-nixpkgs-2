From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiorecollect: init 1.0.2
Date: Thu, 11 Feb 2021 13:29:11 +0000
Message-ID: <112199.rc574500099@nixpkgs.nixlore.dev>
In-Reply-To: <112199.rc572145526@nixpkgs.nixlore.dev>
References: <112199@nixpkgs.nixlore.dev> <112199.rc572145526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112199#discussion_r574500099
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorecollect/default.nix b/pkgs/development/python-modules/aiorecollect/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    freezegun
> +    pytest-asyncio
> +    pytest-cov
> +    pytestCheckHook
> +  ];
> +
> +  # Ignore the examples as they are prefixed with test_
> +  pytestFlagsArray = [ "--ignore examples/" ];

Doesn't work in the case here. `examples` is a directory and located in the project's root.

```bash
Executing pytestCheckPhase
Disabled test file "examples" does not exist. Aborting
```
