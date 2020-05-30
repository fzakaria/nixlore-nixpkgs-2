From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sat, 30 May 2020 09:30:08 +0000
Message-ID: <89164.c636305134@nixpkgs.nixlore.dev>
In-Reply-To: <89164@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#issuecomment-636305134
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream's `Pipfile` no longer explicitly depends on these:
> [pypa/pipenv@v2018.11.26...v2020.5.28diff-1e61a31bf9b94805f869dc4137ec1885L18-L19](https://github.com/pypa/pipenv/compare/v2018.11.26...v2020.5.28diff-1e61a31bf9b94805f869dc4137ec1885L18-L19)
> 
> However, they still seem to be indirect dependencies, as they're still listed in upstream's `Pipfile.lock`:

Pipenv team just changed how they included dev/test deps into Pipfile, instead of repeating setup.py deps in Pipfile they do `pipenv = {path = ".", editable = true, extras = ["tests", "dev"]}` in https://github.com/pypa/pipenv/blob/v2020.5.28/Pipfile#L2, as a result dev and test deps https://github.com/pypa/pipenv/blob/v2020.5.28/setup.py#L34-L46 included into Pipfile.lock.

> Should (and can) we remove the explicit dependencies from the derivation?

The new version can be build without them, while the old version build fails, so I assume it's safe to remove them.
