From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whirlpool-sixth-sense: init at 0.15.1
Date: Mon, 04 Oct 2021 07:13:23 +0000
Message-ID: <140279.rc721095420@nixpkgs.nixlore.dev>
In-Reply-To: <140279.rc720856035@nixpkgs.nixlore.dev>
References: <140279@nixpkgs.nixlore.dev> <140279.rc720856035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140279#discussion_r721095420
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    aioconsole
> +    aiohttp
> +    websockets
> +  ];
> +
> +  postPatch = ''
> +    # Remove parsing of requirements.txt which doesn't exist
> +    sed -i -e '6,7d' setup.py

Addressing https://github.com/abmantis/whirlpool-sixth-sense/pull/3 would solve the issue with the parsing of `requirements.txt` but going for `unstable` works too.
