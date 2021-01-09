From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/gitea: add cache option
Date: Sat, 09 Jan 2021 14:26:41 +0000
Message-ID: <108848.c757240886@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848#issuecomment-757240886
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. Having more flexibility is probably a good idea.

Another way might be to match `cfg.settings.cache.HOST` and configure redis, memcached or other backends supported by gitea. I'm not sure if this might be too much hidden magic though. Setting an option in `settings` should really only add a setting to the configuration file and not have additional side effects. This is why having an option outside `settings` that configures something that *just works* would be preferable, I guess.

Exposing these settings in `services.gitea.cache` might be preferable, since gitea allows for multiple cache backends like Memcache and redis but afaik they are mutually exclusive. Caching to memory seems to be the default and does not take any extra options or configuration, so `settings` might be sufficient.

```nix
services.gitea.cache = {  
    enable = true; # default
    # Produces some thing like
    # HOST="redis://:macaron@127.0.0.1:6379/0?pool_size=100&idle_timeout=180s"
    "redis" =  {  # either "memory", "redis", or "memcache" with different options each
      user = "macaron"; # optional
      host = "127.0.0.1";
      port = 6379; # optional
      database = 0; # optional
      poolSize = 100; # optional
      idle_timeout = 180; # optional
    };
};
```
```nix
# This would produce 
# HOST="network=unix,addr=${redis.unixSocket},db=0,pool_size=100,idle_timeout=180"
services.gitea.cache = {
    enable = true;
    "redis".unixSocket = "/run/redis/redis.sock"; # mutually exclusive with (user, host, port)
}
```

For now, I'd like to only allow "redis" for the adapter, since Memcache might require additional configuration. Users can still set this up manually using the settings.
