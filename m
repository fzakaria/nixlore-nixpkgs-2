From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest_xdist: 2.1.0 -> 2.2.0
Date: Fri, 29 Jan 2021 16:32:31 +0000
Message-ID: <110601.c769910206@nixpkgs.nixlore.dev>
In-Reply-To: <110601@nixpkgs.nixlore.dev>
References: <110601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110601#issuecomment-769910206
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to
```zsh
rg --multiline --multiline-dotall -g "\!pkgs/top-level/python-packages.nix" "pytest_\\d.*?pytest.forked|pytest.forked.*?pytest_\\d"
```
no expression seems to be using both `pytest-forked` as well as a non-standard version of `pytest`.
Adding `pytest` to `pytest-forked`'s `propagatedBuildInputs` should thus not be problematic.
