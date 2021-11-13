From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable multiple instances of redis-server
Date: Sat, 13 Nov 2021 14:15:52 +0000
Message-ID: <142635.c968075267@nixpkgs.nixlore.dev>
In-Reply-To: <142635@nixpkgs.nixlore.dev>
References: <142635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142635#issuecomment-968075267
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that the option looks bad:
> 
> ```
> services.redis.servers."".enable = true;
> ```

@Izorkin, indeed, I find it bad looking too, but to my mind it is a reminder that `redis-server` is not meant to be a global service, and that you should specify a server dedicated to your usage. I mean, naming it `""` or `"default"` leads to the same bad practice this PR wants to get rid of.

> Сan try like this?:
> 
> ```
> services.redis.servers."default".enable = true;
> ```

The thing is that `mkRenamedOptionModule`-ing using `"default"` instead of `""` would break backward compatibility of the Unix user, group and socket path, unless the `"default"` server is singled out to behave like the `""` server, but then what to do with the `""` server? making it a synonym? disallowing it? I prefer to avoid special cases and keep the current 1-to-1 mapping.

> or:
> 
> ```
> services.redis.servers.enable = true;
> services.redis.servers."test1".enable = true;
> services.redis.servers."test2".enable = true;
> ```

Not sure it can be done and that would be confusing because `services.redis.servers` is an attrset, so I would prefer to keep it simple.
What could be done is using `mkAliasOptionModule` instead of `mkRenamedOptionModule`, but again this would weaken the goal of this PR to get rid of any such thing as a global `redis-server`.
