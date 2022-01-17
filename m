From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package conflict: python packages & docker-compose
Date: Mon, 17 Jan 2022 14:35:35 +0000
Message-ID: <155373.c1014610213@nixpkgs.nixlore.dev>
In-Reply-To: <155373@nixpkgs.nixlore.dev>
References: <155373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155373#issuecomment-1014610213
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some additional checks that I've done after getting some help from @K900  on Matrix:

* I have verified that the issue persists even when using `nix-shell --pure`. Packages are importable then too, until docker-compose is added.

* Running `nix-shell -p 'python39.withPackages(ps: [ ps.psycopg2 ])' docker-compose` actually does work. With this I'm able to run `python -c 'import psycopg2'` inside the shell.

But I suppose this still is an issue...?
