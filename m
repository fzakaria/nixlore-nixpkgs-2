From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Sat, 07 Jan 2023 17:45:33 +0000
Message-ID: <209203.c1374548614@nixpkgs.nixlore.dev>
In-Reply-To: <209203@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#issuecomment-1374548614
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thecodrr Hi! I'm the person from Discord that @j0lol was quoting. I think it got a little mangled in translation, but specifically https://github.com/thecodrr/localForage-getItems does not have a package-lock.json in its repo, only a yarn.lock

We would like to support that case eventually (since it is still reproducible with a yarn.lock), but for now in `buildNpmPackage` we can only deal with git deps that have a package-lock.json file (it only matters because pacote/npm runs install scripts for git deps, which requires dev dependencies that aren't locked in the downstream dependent package-lock.json, only the upstream one -- for registry deps, install scripts aren't run so it's not a problem there iirc)

So the options that could make it immediately supported for a from-source build via `buildNpmPackage` would be to either upload it to the registry or add a package-lock.json to that repository (since it does appear to be yours)

Thanks for chiming in on this PR and trying to assist :)
