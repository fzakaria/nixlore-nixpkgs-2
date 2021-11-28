From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: relax dependencies
Date: Sun, 28 Nov 2021 22:35:41 +0000
Message-ID: <147483.rc757961115@nixpkgs.nixlore.dev>
In-Reply-To: <147483.rc757501809@nixpkgs.nixlore.dev>
References: <147483@nixpkgs.nixlore.dev> <147483.rc757501809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147483#discussion_r757961115
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -179,10 +179,13 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
> +      --replace "async_timeout==3.0.1" "async_timeout" \
> +      --replace "awesomeversion==21.10.1" "awesomeversion" \
> +      --replace "aiohttp==3.7.4.post0" "aiohttp" \
>        --replace "bcrypt==3.1.7" "bcrypt" \
>        --replace "pip>=8.0.3,<20.3" "pip" \
>        --replace "pyyaml==6.0" "pyyaml" \
> -      --replace "yarl==1.6.3" "yarl==1.7.0"
> +      --replace "yarl==1.6.3" "yarl"

Yeah, but we could have something generic since they pretty much use the same syntax to declare its values. Maybe as a function available to Python derivations like we already have the `substituteInPlace`, so we could have maybe `relaxPythonDependencies setup.cfg ...` instead.
