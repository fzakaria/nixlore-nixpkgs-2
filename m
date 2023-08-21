From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Mon, 21 Aug 2023 15:01:01 +0000
Message-ID: <245394.c1686498700@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1686498700
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it.

At [line 22 of `api/graph/celery.go`](https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/b456338259c82664eb0e2ea1b54fd8afe97fa49f/item/api/graph/celery.go#L22), `builds` pulls the `redis` config option from the INI file, which is the URI for Celery workers.

When running in the default local configuration, the Redis store is on the same machine as the worker, so the connection is established via socket, resulting in a URI with a `redis+socket://` schema. The Celery library for Python mandates this schema (although it is currently undocumented, see https://github.com/celery/celery/pull/6988), but unfortunately that is not the case for the Go library.
More specifically, the deprecated functions [`NewRedisCeleryBroker`](https://github.com/gocelery/gocelery/blob/825d89059344006c104412e628d456b3a111a6a5/redis_broker.go#L33) and [`NewRedisCeleryBackend`](https://github.com/gocelery/gocelery/blob/825d89059344006c104412e628d456b3a111a6a5/redis_backend.go#L31) of [gocelery](https://github.com/gocelery/gocelery) ultimately rely on a call to the deprecated [`NewRedisPool`](https://github.com/gocelery/gocelery/blob/825d89059344006c104412e628d456b3a111a6a5/redis_broker.go#L90C24-L90C24), which in turn tries to open a connection to Redis by passing the connection URI to the [`DialURL`](https://github.com/gomodule/redigo/blob/d6854479365f0307560fa28e18e2bd0634b05229/redis/conn.go#L320) function of [redigo](https://github.com/gomodule/redigo).
The `invalid redis URL scheme: redis+socket` error message is the result of the `DialURLContext` function of redigo [not knowing what to do with that schema](https://github.com/gomodule/redigo/blob/d6854479365f0307560fa28e18e2bd0634b05229/redis/conn.go#L335).

The reason why nobody reported this bug before is probably because everyone using `builds` is either connecting to the local Redis instance via loopback, using a standard `redis://` schema, or is running a remote Redis store.

What can we do now? I think that, for the time being, we should either patch the Go source code with something that mangles the schema into the right form (difficult), or we should make it so that the local Redis instance, at least for `builds`, is accessed through a loopback connection, so that both Python Celery and redigo are happy (easy).
We should also think about informing upstream of this issue, since it is something they should either explicitly state as unsupported in their documentation, or manage in their code. Maybe the problem will disappear once they refactor to remove the deprecated functions, as they will have to interface with redigo directly, but, given the fact that this bug has gone unnoticed for so long, I wouldn't count on that.
