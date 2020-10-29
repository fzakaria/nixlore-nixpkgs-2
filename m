From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Thu, 29 Oct 2020 17:34:04 +0000
Message-ID: <101533.c718909211@nixpkgs.nixlore.dev>
In-Reply-To: <101533@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#issuecomment-718909211
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we could fetch this from GitHub and set `format = "pyproject";` so it would build from the `pyproject.toml`. We don't strictly need a setup.py. But IIRC the following part is missing in `pyproject.toml`.

```
[build-system]
requires = ["poetry-core>=1.0.0"]
build-backend = "poetry.core.masonry.api"
```

The author only uses this with poetry to develop, build and publish, so they don't need that explicitly.

The test phase uses the unittest module: https://github.com/mingrammer/diagrams/blob/master/.github/workflows/test.yml#L35

The problems remind me of https://github.com/supakeen/pinnwand/issues/93.
