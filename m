From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.aionotify: init at 0.2.0
Date: Mon, 21 Sep 2020 16:04:07 +0000
Message-ID: <98406.rc492177019@nixpkgs.nixlore.dev>
In-Reply-To: <98406.patch.25837fb34528@nixpkgs.nixlore.dev>
References: <98406@nixpkgs.nixlore.dev> <98406.patch.25837fb34528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98406#discussion_r492177019
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aionotify/default.nix b/pkgs/development/python-modules/aionotify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    asynctest
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rbarrois/i3paionotify";
> +    description = "Simple, asyncio-based inotify library for Python";
> +    license = with lib.licenses; [ bsd2 ];
> +    platforms = platforms.linux;

Using the same recommendation as upstream: https://github.com/rbarrois/aionotify/blob/master/setup.py#L49

Makes sense since inotify should be a Linux-only syscall.
