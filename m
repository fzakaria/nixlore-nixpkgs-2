From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: many python builds failing due to DeprecationWarning
Date: Sun, 24 Apr 2022 20:34:54 +0000
Message-ID: <170080.c1107913670@nixpkgs.nixlore.dev>
In-Reply-To: <170080@nixpkgs.nixlore.dev>
References: <170080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170080#issuecomment-1107913670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [gist.github.com/samuela/f4dad8455762fe70ef44044140081814](https://gist.github.com/samuela/f4dad8455762fe70ef44044140081814)_ (too large to embed)_

Those logs are incomplete and not very helpful. If we have the full logs most of the time it is very easy to pin down the failure.

> Why is deprecation warning an error instead of an warning?

Because people set ***** options like https://docs.pytest.org/en/6.2.x/warnings.html https://github.com/jupyterlab/jupyterlab_server/blob/main/pyproject.toml#L34-L38

> What changed caused this?

> caused new DeprecationWarnings

Updating pytest which always causes problems.

> Yet another case of staging causing mass breakages...

Yeah, this is deemed to happen. We cannot possible test everything and things just happen to break from time to time. 

But it didn't take me longer than a few minutes to pin point this down to pytest and figuring out the problematic setting.
