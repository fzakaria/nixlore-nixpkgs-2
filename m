From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulture: init at 1.6
Date: Sat, 01 Aug 2020 21:46:55 +0000
Message-ID: <94396.c667591019@nixpkgs.nixlore.dev>
In-Reply-To: <94396@nixpkgs.nixlore.dev>
References: <94396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94396#issuecomment-667591019
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak thanks for catching that. I hadn't yet tried to build with sandboxing (but now realize that is super important!). I think the issue was trying to run the tests with `tox` (which does some impure stuff trying to create virtualenvs and pip-install test dependencies).

I found a [couple](https://github.com/mcwitt/nixpkgs/blob/63cacba96ef68921ee7a2a18ed2af5b7f0937b3c/pkgs/development/python-modules/pytest-factoryboy/default.nix#L27) of [examples](https://github.com/mcwitt/nixpkgs/blob/63cacba96ef68921ee7a2a18ed2af5b7f0937b3c/pkgs/development/python-modules/west/default.nix#L25) of packages using `tox` where we either fall back `pytest` or disable checks altogether. For now I opted to use `pytest` directly, and that builds ok in sandbox for me.
