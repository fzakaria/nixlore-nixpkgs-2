From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud27: init
Date: Thu, 15 Jun 2023 09:42:21 +0000
Message-ID: <237736.c1592716430@nixpkgs.nixlore.dev>
In-Reply-To: <237736@nixpkgs.nixlore.dev>
References: <237736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237736#issuecomment-1592716430
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is running **FINE** **except** for the memcache locking option where NC27 is saying to me "oh you are locking with database, bad!" for some reason. Did the configuration change?
> 
> I run with the following relevant fragment:
> 
> ```
>     caching = {
>       redis = true;
>       apcu = true;
>     };
>     extraOptions = {
>       redis = {
>         host = "/run/redis-nextcloud/redis.sock";
>         port = 0;
>       };
>       memcache = {
>         local = "\\OC\\Memcache\\Redis";
>         distributed = "\\OC\\Memcache\\Redis";
>         locking = "\\OC\\Memcache\\Redis";
>       };
>     };
> ```

you can use enableRedis too :)
