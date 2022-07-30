From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-lsp-server: fix build
Date: Sat, 30 Jul 2022 19:13:49 +0000
Message-ID: <183862.r1056470572@nixpkgs.nixlore.dev>
In-Reply-To: <183862@nixpkgs.nixlore.dev>
References: <183862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183862#pullrequestreview-1056470572
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The `postPatch` section](https://github.com/NixOS/nixpkgs/pull/183862/files#diff-413842a312e7c53bb96278ec4c969e74f6e6c8bbab752c15b3a3ffe3ee3a6b63R55-R58) can be removed now, since those lines were moved to `pyproject.toml` in 1.5.0 (see https://github.com/python-lsp/python-lsp-server/pull/207) but you added `pytest-cov` anyway which removes the need for those lines afaik

If the `--junitxml=pytest.xml` and `mccabe` lines are still relevant, though, `setup.cfg` should be changed to `pyproject.toml` on line 55
