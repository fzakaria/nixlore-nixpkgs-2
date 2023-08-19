From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: unpin and fix build dependencies
Date: Sat, 19 Aug 2023 09:20:45 +0000
Message-ID: <250124.rc1299161692@nixpkgs.nixlore.dev>
In-Reply-To: <250124.patch.1101d862193b@nixpkgs.nixlore.dev>
References: <250124@nixpkgs.nixlore.dev> <250124.patch.1101d862193b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250124#discussion_r1299161692
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -368,6 +370,9 @@ in python.pkgs.buildPythonApplication rec {
>        ) relaxedConstraints)}
>        pyproject.toml
>      substituteInPlace tests/test_config.py --replace '"/usr"' '"/build/media"'
> +
> +    sed -i 's/setuptools[~=]/setuptools>/' pyproject.toml
> +    sed -i 's/wheel[~=]/wheel>/' pyproject.toml

Have you tried adding it to `relaxedConstraints` above?
