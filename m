From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Tue, 06 Aug 2024 20:24:07 +0000
Message-ID: <244121.rc1706071569@nixpkgs.nixlore.dev>
In-Reply-To: <244121.rc1705799237@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev> <244121.rc1705799237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#discussion_r1706071569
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

Actually now that I think about it, it's kinda weird that `withVoice` is on by default. I wonder why `discord.py` has it on by default, since it's in inherited from that. Nonetheless, the need to patch files with paths of optional dependencies muddies this a bit.
