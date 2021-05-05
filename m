From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.roombapy: 1.6.2-1 -> 1.6.3
Date: Wed, 05 May 2021 13:20:26 +0000
Message-ID: <121776.rc626557954@nixpkgs.nixlore.dev>
In-Reply-To: <121776.patch.00427b462b82@nixpkgs.nixlore.dev>
References: <121776@nixpkgs.nixlore.dev> <121776.patch.00427b462b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121776#discussion_r626557954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
> @@ -1,31 +1,41 @@
> [...]
> -  pytestFlagsArray = [ "tests/" "--ignore=tests/test_discovery.py" ];
> +  checkInputs = [
> +    amqtt
> +    pytest-asyncio
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "tests/" ];

This argument does not seem required, the tests run just fine without it.
