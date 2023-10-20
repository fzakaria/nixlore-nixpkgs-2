From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Fri, 20 Oct 2023 14:35:04 +0000
Message-ID: <251950.c1772858455@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1772858455
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an effort to hopefully move this forward, I've looked through nixpkgs and tried finding occurrences of both proposed solutions.

> Upstream uses systemd unit templating for this, but I think this doesn't make sense on NixOS?

Searching for [`@".`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%40%22.&type=code) returns a few instances of unit templating being used, with the only (non-systemd) related module being [`kresd`](https://github.com/NixOS/nixpkgs/blob/d042a296139c6a111be3e3d5dc9ef6783b5e7c16/nixos/modules/services/networking/kresd.nix#L135).

> The path forward would probably to create systemd units by ourself appropriately.

 [`services.redis.servers`](https://github.com/NixOS/nixpkgs/blob/d042a296139c6a111be3e3d5dc9ef6783b5e7c16/nixos/modules/services/databases/redis.nix#L339) does it that way.

I'm not qualified to say which solution would be better for the `mastodon` module.
