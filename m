From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poetry: 1.4.2 -> 1.5.1
Date: Sun, 28 May 2023 07:42:53 +0000
Message-ID: <233393.r1448024373@nixpkgs.nixlore.dev>
In-Reply-To: <233393@nixpkgs.nixlore.dev>
References: <233393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233393#pullrequestreview-1448024373
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 233393` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist

  4 packages built:

- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist

##### Reviewed points

- [x] changes are backward compatible
- [x] removed options are declared with `mkRemovedOptionModule`
- [x] changes that are not backward compatible are documented in release notes
- [ ] module tests succeed on ARCHITECTURE
- [x] options types are appropriate
- [x] options description is set
- [ ] options example is provided
- [x] documentation affected by the changes is updated

##### Possible improvements

Documenting how to invoke with and without plugins from a nixos configuration or flake would be helpful.

##### Comments

Fails to build on `x86_64-linux` due to plugin dependency build failures.

Failures are, ironically, due to `AttributeError: 'PyProjectTOML' object has no attribute 'file'` during the `test_e2e.py` portion of the `pytestCheckPhase`, rather than failure to actually build the plugin. May be simple incompatibility in `toml`?

Diagnosis may be complicated by apparent failure building (optional) `pandas` dependency for `python-3.10` in latest `nixpkgs` commits.
