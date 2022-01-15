From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord{,-ptb,-canary}: add derivations for {x86_64,aarch64}-darwin
Date: Sat, 15 Jan 2022 01:15:13 +0000
Message-ID: <155020.rc785248950@nixpkgs.nixlore.dev>
In-Reply-To: <155020.rc785246155@nixpkgs.nixlore.dev>
References: <155020@nixpkgs.nixlore.dev> <155020.rc785246155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155020#discussion_r785248950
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

you can compute this locally:
```
$ nix-prefetch-url "https://dl-canary.discordapp.net/apps/osx/0.0.264/DiscordCanary.dmg"
path is '/nix/store/nw6pavknfjy3l4z4kl3rwn7z5qk73him-DiscordCanary.dmg'
10gagrrnf1vbj8fj7b0gpqxpclgphy005aggsd76mwny9zij06lm
```
