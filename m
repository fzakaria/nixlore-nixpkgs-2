From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: store dist (wheel/sdist) in dist output
Date: Tue, 13 Sep 2022 19:25:22 +0000
Message-ID: <190487.c1245860826@nixpkgs.nixlore.dev>
In-Reply-To: <190487@nixpkgs.nixlore.dev>
References: <190487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190487#issuecomment-1245860826
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that adbc59c9d3b6be2cdb1c29b84afa8b30d9cc7593 `buildPython*: store dist (wheel/sdist) in dist output` dendered  `cvise` and `python3Packages.scipy` to fail builds in `staging` as:

```
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
/nix/store/hlihc9dxb0rk56ln3k7f2394h6jb3ayv-stdenv-linux/setup: line 1399: pushd: dist: No such file or directory
```
