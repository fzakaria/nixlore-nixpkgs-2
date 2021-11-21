From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clickhouse: add package option
Date: Sun, 21 Nov 2021 19:24:55 +0000
Message-ID: <137176.c974878575@nixpkgs.nixlore.dev>
In-Reply-To: <137176@nixpkgs.nixlore.dev>
References: <137176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137176#issuecomment-974878575
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a big fan of having a `package` option for most modules:

Often in production you need to use a different version/override of the package than in other parts of the system (e.g. as a dev dependency). Often you also want to run different machines with different package versions, e.g. for rolling upgrades of distributed systems. That gets messy and error-prone quickly with conditionally applied overlays.

For this reason, we do this with many service modules, none of which are like `systemd` or `sudo`:

* `services.postgresql.package`
* `services.mysql.package`
* `services.redis.package`
* `services.consul.package`

Clickhouse should be equally configurable.
