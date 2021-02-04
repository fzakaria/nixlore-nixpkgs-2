From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: improve checkInputs package selection
Date: Thu, 04 Feb 2021 13:55:59 +0000
Message-ID: <111921.rc570241179@nixpkgs.nixlore.dev>
In-Reply-To: <111921.patch.730eda4a695c@nixpkgs.nixlore.dev>
References: <111921@nixpkgs.nixlore.dev> <111921.patch.730eda4a695c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111921#discussion_r570241179
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -96,22 +96,43 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
> +    asynctest
> +    pytest-aiohttp
> +    pytestCheckHook
> +    pytest_xdist
> +    requests-mock
> +    # component dependencies
> +    pyotp
> +  ] ++ lib.concatMap (component: getPackages component py.pkgs) componentTests;

Nice!
