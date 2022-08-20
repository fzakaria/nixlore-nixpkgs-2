From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: fix build failure due to failing tests
Date: Sat, 20 Aug 2022 13:41:11 +0000
Message-ID: <187315.c1221317182@nixpkgs.nixlore.dev>
In-Reply-To: <187315@nixpkgs.nixlore.dev>
References: <187315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187315#issuecomment-1221317182
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look at [**Hydra's**](https://hydra.nixos.org/build/187896077/log) last build log test session section:
```
============================= test session starts ==============================
platform linux -- Python 3.10.6, pytest-7.1.2, pluggy-1.0.0
rootdir: /build/source, configfile: pyproject.toml
plugins: xdist-2.5.0, forked-1.4.0, anyio-3.5.0
gw0 [550] / gw1 [550]m
........................................................................ [ 13%]
........................................................................ [ 26%]
........................................................................ [ 39%]
............s.................................................xxxx.x.... [ 52%]
........................................................................ [ 65%]
........................................................................ [ 78%]
........................................................................ [ 91%]
.......................X......................                           [100%]
======= 543 passed, 1 skipped, 5 xfailed, 1 xpassed in 490.37s (0:08:10) =======
```

... and i was wondering why it looks different to **my** build log :thinking: :

```
============================= test session starts ==============================
platform linux -- Python 3.10.6, pytest-7.1.2, pluggy-1.0.0
rootdir: /build/source, configfile: pyproject.toml
plugins: xdist-2.5.0, forked-1.4.0, anyio-3.5.0
gw0 [550] / gw1 [550] / gw2 [550] / gw3 [550] / gw4 [550] / gw5 [550] / gw6 [550] / gw7 [550]m
........................................................................ [ 13%]
........................................................................ [ 26%]
......................................................................s. [ 39%]
......................................x................................. [ 52%]
...............x..x...x..x.........................................F.... [ 65%]
........................................................................ [ 78%]
.....................................................................X.. [ 91%]
......................................F.......                           [100%]
=================================== FAILURES ===================================
______________________________ test_PointCloudDot ______________________________
[gw5] linux -- Python 3.10.6 /nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/bin/python3.10
...
__________________________________ test_Torus __________________________________
[gw6] linux -- Python 3.10.6 /nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/bin/python3.10
...
=========================== short test summary info ============================
FAILED tests/test_graphical_units/test_mobjects.py::test_PointCloudDot
FAILED tests/test_graphical_units/test_threed.py::test_Torus
== 2 failed, 541 passed, 1 skipped, 5 xfailed, 1 xpassed in 289.21s (0:04:49) ==
```
Should the tests not have the same results?

My complete build log: [manim.log](https://github.com/NixOS/nixpkgs/files/9387198/manim.log)
