From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Sun, 10 Nov 2024 06:56:07 +0000
Message-ID: <254369.c2466613910@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2466613910
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I faced the same issue when `pgadmin4` decided to switch to `v2` versions of `yarn.lock`. The hacky way I circumvented the issue for `nixpkgs`  was to use the `yarn-lock-converter` https://github.com/VHT/yarn-lock-converter in my update script to convert the newer v2 to v1. https://github.com/NixOS/nixpkgs/blob/343b0a2225308ff6b8f2a1638f8664bc4bc7037b/pkgs/tools/admin/pgadmin/update.sh#L57 This way I converted the yarn file for the newer version. The problem here is

>The modern yarn lockfile does not contain the registry metadata needed to fill in hte yarn v1 resolved and integrity fields, nor does yarn store this in the local cache. To fill in these fields, this package needs to make HTTPS requests to the npm registry.

So it won't work in builders with no internet connection. 
@szlend wouldn't it be possible to implement a `v2` version of `yarnOfflineCache` as you did in your example and use it for projects which utilize `v2` lockfiles and leave the older `yarnOfflineCache` for the existing v1 versions?

This way newer projects could use the newer `yarn.lock` files while older projects (and their derivations) won't break?
