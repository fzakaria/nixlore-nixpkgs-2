From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: improve checkInputs package selection
Date: Thu, 04 Feb 2021 15:12:25 +0000
Message-ID: <111921.rc570301693@nixpkgs.nixlore.dev>
In-Reply-To: <111921.patch.730eda4a695c@nixpkgs.nixlore.dev>
References: <111921@nixpkgs.nixlore.dev> <111921.patch.730eda4a695c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111921#discussion_r570301693
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -96,22 +96,43 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
>  
>    checkInputs = [
> -    asynctest pytestCheckHook pytest-aiohttp pytest_xdist requests-mock hass-nabucasa netdisco pydispatcher
> -  ];
> +    # test infrastructure
> +    asynctest
> +    pytest-aiohttp
> +    pytest-xdist

Migrated from `pytest_xdist` to `pytest-xdist`.
