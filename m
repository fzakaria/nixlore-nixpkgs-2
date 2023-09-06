From: "malvex" <malvex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: add pysocks dependency
Date: Wed, 06 Sep 2023 02:28:36 +0000
Message-ID: <253528.rc1316634325@nixpkgs.nixlore.dev>
In-Reply-To: <253528.rc1316579875@nixpkgs.nixlore.dev>
References: <253528@nixpkgs.nixlore.dev> <253528.rc1316579875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253528#discussion_r1316634325
X-GitHub-Login: malvex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
> @@ -60,6 +60,8 @@ python.pkgs.buildPythonPackage rec {
>      prometheus-client
>      # sqlite
>      aiosqlite
> +    # proxy support
> +    pysocks

Thanks for pointing that out, I have missed that file.

Honestly I am actually not sure which one should be there. Upstream also says pysocks in the config file here: https://github.com/mautrix/telegram/blob/master/mautrix_telegram/example-config.yaml#L644
... That's where I got it from.

On top of that, documentation doesn't mention any socks dependency for telegram at all, while for facebook it says pysocks: https://docs.mau.fi/bridges/python/optional-dependencies.html#mautrix-telegram

The need for this dependency comes from telethon package, that is used for handling the connection, and so it gets even more confusing when you check their optional deps, they have both in there!...  https://github.com/LonamiWebs/Telethon/blob/v1/optional-requirements.txt

After more investigating, **it appears that the library actually supports both python-socks and pysocks**, as you can see here: https://github.com/LonamiWebs/Telethon/blob/v1/telethon/network/connection/connection.py#L173

From github of both projects, it seems that pysocks is significantly more popular, however it wasn't touched since 2019, while python-socks a little bit more recent, but there is not a huge activity either.

I am leaving the decision up to you, which library you want to use. If you want python-socks, I can update the PR.
