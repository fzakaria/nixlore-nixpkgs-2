From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use redis.servers
Date: Sun, 20 Mar 2022 22:07:44 +0000
Message-ID: <160913.c1073358339@nixpkgs.nixlore.dev>
In-Reply-To: <160913@nixpkgs.nixlore.dev>
References: <160913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160913#issuecomment-1073358339
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just looked into the [Mastodon docs](https://docs.joinmastodon.org/admin/backups/) and to me it looks like losing the Redis db isn't much of a big deal?

> Losing the Redis database is almost harmless: The only irrecoverable data will be the contents of the Sidekiq queues and scheduled retries of previously failed jobs. The home and list feeds are stored in Redis, but can be regenerated with tootctl.

Considering this, I'd propose we add release notes about the change, but do nothing more about it. We could add @Izorkin [snippet](https://github.com/NixOS/nixpkgs/pull/160913#issuecomment-1052120775) to the release notes. But I'm against adding any migration logic to the module. I'm especially against any new options, as they'd need to be deprecated in the future and that always complicates things.

> Should change services Redis DB username from `redis` to `mastodon` or `redis-mastodon` ?

Let's just leave it blank and use the default? [That would be `redis-mastodon`.](https://search.nixos.org/options?channel=unstable&show=services.redis.servers.%3Cname%3E.user&from=0&size=50&sort=relevance&type=packages&query=redis+user)
