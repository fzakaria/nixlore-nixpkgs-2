From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable multiple instances of redis-server
Date: Wed, 03 Nov 2021 20:30:40 +0000
Message-ID: <142635.c959978124@nixpkgs.nixlore.dev>
In-Reply-To: <142635@nixpkgs.nixlore.dev>
References: <142635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142635#issuecomment-959978124
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that the option looks bad:
```
services.redis.servers."".enable = true;
```
Сan try like this?:
```
services.redis.servers."default".enable = true;
```
or:
```
services.redis.servers.enable = true;
services.redis.servers."test1".enable = true;
services.redis.servers."test2".enable = true;
```
