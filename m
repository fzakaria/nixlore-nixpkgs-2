From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 02:15:52 +0000
Message-ID: <215228.r1288355678@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#pullrequestreview-1288355678
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First pass. A few changes that are required on all packages:

- We require running tests, when they're available
  - if not available on pypi, we fetch from the git source
- We require explicit `nativeCheckInputs`, usually `pytestCheckHook` or `unittestCheckHook`
- We require a `format` set just below `version`
  - `pyproject.toml`? then `pyproject`
  - `setup.py`? `setuptools`
- The fetcher should use `hash`, not the legacy `sha256` attribute
