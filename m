From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud deployement fails with caching.apcu set to false
Date: Mon, 17 Jul 2023 07:56:19 +0000
Message-ID: <242675.c1637550709@nixpkgs.nixlore.dev>
In-Reply-To: <242675@nixpkgs.nixlore.dev>
References: <242675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242675#issuecomment-1637550709
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configureRedis` only sets `memcache.distributed` & `memcache.locking` to `\OC\Memcache\Redis` while `memcache.local` remains using APCu.

See also the administrator manual: https://docs.nextcloud.com/server/27/admin_manual/configuration_server/caching_configuration.html

Basically, it's recommended to use Redis in case of larger setups (or clustered setups), but even then the upstream recommendation is to use APCu for local caching:

> APCu is faster at local caching than Redis. If you have enough memory, use APCu for Memory Caching and Redis for File Locking. If you are low on memory, use Redis for both.

So basically, `configureRedis` follows the upstream recommendation. Of course, you're free to use Redis for local caching as well, but you have to configure it manually:

```
services.nextcloud.extraOptions."memcache.local" = ''\OC\Memcache\Redis'';
```
