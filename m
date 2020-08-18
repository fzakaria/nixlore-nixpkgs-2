From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sopel: 7.0.5 -> 7.0.6
Date: Tue, 18 Aug 2020 14:40:23 +0000
Message-ID: <95689.c675519579@nixpkgs.nixlore.dev>
In-Reply-To: <95689@nixpkgs.nixlore.dev>
References: <95689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95689#issuecomment-675519579
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No space left on device 🤷

Have you run ``nix-collect-garbage`` recently? I keep freeing up 10s of GBs using that from running ``nix-review`` all the time.

A few packages don't build with this as-is due to mocket build failures:

```
$ nix-review pr 95689:

https://github.com/NixOS/nixpkgs/pull/95689
4 packages failed to build:
python27Packages.mocket python37Packages.geoip2 python37Packages.mocket python37Packages.sopel

6 packages built:
python37Packages.maxminddb python38Packages.geoip2 python38Packages.maxminddb python38Packages.mocket python38Packages.sopel zeronet
```
Mocket might be able to be disabled on python2:
```nix
{ ...
, isPy3k
, ...
}:

buildPythonPackage {
  disabled = ! isPy3k;
}
```

Last log lines from failed mocket builds:
```
builder for '/nix/store/k34nyxsvlihrx17sd7scz84sz3df8r61-python2.7-mocket-3.8.7.drv' failed with exit code 1; last 10 log lines:
      replace_conflicting=replace_conflicting
    File "/nix/store/gz139sqlwiyycgbw1hws53q1c2v2vfa4-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/pkg_resources/__init__.py", line 1065, in best_match
      return self.obtain(req, installer)
    File "/nix/store/gz139sqlwiyycgbw1hws53q1c2v2vfa4-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/pkg_resources/__init__.py", line 1077, in obtain
      return installer(requirement)
    File "/nix/store/gz139sqlwiyycgbw1hws53q1c2v2vfa4-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/dist.py", line 777, in fetch_build_egg
      return fetch_build_egg(self, req)
    File "/nix/store/gz139sqlwiyycgbw1hws53q1c2v2vfa4-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/installer.py", line 130, in fetch_build_egg
      raise DistutilsError(str(e))
  distutils.errors.DistutilsError: Command '['/nix/store/6xyf4rb6ch0xgf6c7x2p0g6l6k76yqn2-python-2.7.18/bin/python2.7', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpzo20Gd', '--quiet', 'pipenv']' returned non-zero exit status 1
builder for '/nix/store/pqh0as41fqx8qqa2gih7rnz1wl4lawdf-python3.7-mocket-3.8.7.drv' failed with exit code 1; last 10 log lines:
      replace_conflicting=replace_conflicting
    File "/nix/store/z00af9n2g82fiw3yqhdzhh6bm90x5b3n-python3.7-setuptools-47.3.1/lib/python3.7/site-packages/pkg_resources/__init__.py", line 1065, in best_match
      return self.obtain(req, installer)
    File "/nix/store/z00af9n2g82fiw3yqhdzhh6bm90x5b3n-python3.7-setuptools-47.3.1/lib/python3.7/site-packages/pkg_resources/__init__.py", line 1077, in obtain
      return installer(requirement)
    File "/nix/store/z00af9n2g82fiw3yqhdzhh6bm90x5b3n-python3.7-setuptools-47.3.1/lib/python3.7/site-packages/setuptools/dist.py", line 754, in fetch_build_egg
      return fetch_build_egg(self, req)
    File "/nix/store/z00af9n2g82fiw3yqhdzhh6bm90x5b3n-python3.7-setuptools-47.3.1/lib/python3.7/site-packages/setuptools/installer.py", line 130, in fetch_build_egg
      raise DistutilsError(str(e))
  distutils.errors.DistutilsError: Command '['/nix/store/9hdzs3g6rb76grwzlsbxyxwxg2n0fl4a-python3-3.7.8/bin/python3.7', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpxdi3ysc3', '--quiet', 'pipenv']' returned non-zero exit status 1.
```
