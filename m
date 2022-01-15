From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord{,-ptb,-canary}: add derivations for {x86_64,aarch64}-darwin
Date: Sat, 15 Jan 2022 01:18:48 +0000
Message-ID: <155020.rc785249511@nixpkgs.nixlore.dev>
In-Reply-To: <155020.rc785246155@nixpkgs.nixlore.dev>
References: <155020@nixpkgs.nixlore.dev> <155020.rc785246155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155020#discussion_r785249511
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -1,35 +1,89 @@
> [...]
> +          "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
> +        sha256 = "1jjbd9qllgcdpnfxg5alxpwl050vzg13rh17n638wha0vv4mjhyv";
> +      };
> +    };
> +    x86_64-darwin = {
> +      stable = fetchurl {
> +        url = "https://dl.discordapp.net/apps/osx/${version}/Discord.dmg";
> +        sha256 = lib.fakeSha256;

You can also do something like
```
$ nix-instantiate --eval -E 'with import ./. { system = "x86_64-darwin"; }; lib.head discord.src.urls'
"https://dl.discordapp.net/apps/osx/0.0.264/Discord.dmg"
```
to figure our the urls
