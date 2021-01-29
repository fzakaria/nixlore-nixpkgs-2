From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest_xdist: 2.1.0 -> 2.2.0
Date: Fri, 29 Jan 2021 16:10:17 +0000
Message-ID: <110601.c769897267@nixpkgs.nixlore.dev>
In-Reply-To: <110601@nixpkgs.nixlore.dev>
References: <110601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110601#issuecomment-769897267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to
```zsh
rg --multiline --multiline-dotall -g "\!pkgs/top-level/python-packages.nix" "pytest_\\d.*?pytest.xdist|pytest.xdist.*?pytest_\\d"
```
only `psautohint` is using `pytest-xdist` as well as a non-standard version of `pytest`.
I will make it use `pytest` instead of `pytest_5` and then add `pytest` to `pytest_xdist`'s `propagatedBuildInputs`.
cc @sternenseemann
