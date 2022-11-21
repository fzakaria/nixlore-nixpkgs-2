From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopep8: replace toml with tomli
Date: Mon, 21 Nov 2022 21:53:07 +0000
Message-ID: <200578.c1322698508@nixpkgs.nixlore.dev>
In-Reply-To: <200578@nixpkgs.nixlore.dev>
References: <200578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200578#issuecomment-1322698508
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upstream `python-lsp-server` considers the lack of declared `toml` dependency a bug: https://github.com/python-lsp/python-lsp-server/issues/260 . I've succesfully built `python-lsp-server` with `toml` added to its `passthru.optional-dependencies.all` attribute - just like the upstream issue proposes adding to its optional dependencies - on top of this PR. So I propose we add that in nixpkgs already ahead of upstream, so we can fix autopep8 without breaking things.

```
20 packages built:
cmake-format cmake-language-server python310Packages.autopep8 python310Packages.django_silk python310Packages.pyls-flake8 python310Packages.pyls-isort python310Packages.pyls-spyder python310Packages.pylsp-mypy python310Packages.python-lsp-black python310Packages.python-lsp-server spyder python39Packages.autopep8 python39Packages.django_silk python39Packages.pyls-flake8 python39Packages.pyls-isort python39Packages.pyls-spyder python39Packages.pylsp-mypy python39Packages.python-lsp-black python39Packages.python-lsp-server python39Packages.spyder
```
