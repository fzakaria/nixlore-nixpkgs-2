From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sat, 30 May 2020 08:52:56 +0000
Message-ID: <89164.c636301281@nixpkgs.nixlore.dev>
In-Reply-To: <89164@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#issuecomment-636301281
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation depends on `invoke` and `parver`:
https://github.com/NixOS/nixpkgs/blob/f93148b7b9cf222dcea82b5bf607b9e756720853/pkgs/development/tools/pipenv/default.nix#L38

Upstream's `Pipfile` no longer explicitly depends on these:
https://github.com/pypa/pipenv/compare/v2018.11.26...v2020.5.28#diff-1e61a31bf9b94805f869dc4137ec1885L18-L19

However, they still seem to be indirect dependencies, as they're still listed in upstream's `Pipfile.lock`:
- [`invoke` in pipenv 2020.5.28's `Pipfile.lock`](https://github.com/pypa/pipenv/blob/v2020.5.28/Pipfile.lock#L381-L388)
- [`parver` in pipenv 2020.5.28's `Pipfile.lock`](https://github.com/pypa/pipenv/blob/v2020.5.28/Pipfile.lock#L522-L529)

Should (and can) we remove the explicit dependencies from the derivation?
