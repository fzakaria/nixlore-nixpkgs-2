From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: misc module changes
Date: Wed, 09 Nov 2022 19:49:40 +0000
Message-ID: <200319.r1174629348@nixpkgs.nixlore.dev>
In-Reply-To: <200319@nixpkgs.nixlore.dev>
References: <200319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200319#pullrequestreview-1174629348
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@ajs124 , I'm not an advanced user of Redis, and I've never used anything in Redis needing it to rewrite its config file. AFAICS, this is only done when configuring a sentinel, but not otherwise. Meaning that only users advanced enough to use a sentinel will get a `/var/lib/${redisName name}/redis.conf` different than
a single include of `/run/${redisName name}/nixos.conf`.
If I'm right, then I'd say that a release note mentioning this new behavior is enough, and there's no need for an option.
