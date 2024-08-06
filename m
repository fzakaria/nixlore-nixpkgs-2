From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Tue, 06 Aug 2024 19:55:37 +0000
Message-ID: <244121.rc1706043123@nixpkgs.nixlore.dev>
In-Reply-To: <244121.rc1705799237@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev> <244121.rc1705799237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#discussion_r1706043123
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +  ] ++ lib.optionals withVoice [
> +    libopus
> +    pynacl
> +    ffmpeg
> +  ];

The problem with using optional dependencies like that is that the package itself needs to apply certain patches in order for the optional dependencies to be used properly. Would the package need to have both a `withVoice` toggle and have downstream packages add in the optional dependencies, even though the optional dependencies are included by default?
