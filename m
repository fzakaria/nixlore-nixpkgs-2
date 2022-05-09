From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages.staging fails to build
Date: Mon, 09 May 2022 23:18:21 +0000
Message-ID: <170946.c1121677296@nixpkgs.nixlore.dev>
In-Reply-To: <170946@nixpkgs.nixlore.dev>
References: <170946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170946#issuecomment-1121677296
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still (slowly) bisecting the loss of enableParallelBuild: 

```
git bisect start
# bad: [8ba23e138d9714bf309facf0003d69b1f8b86265] Merge remote-tracking branch 'nixpkgs/staging-next' into staging
git bisect bad 8ba23e138d9714bf309facf0003d69b1f8b86265
# good: [35619ce1e513fa044b341f62a633deaa458eed06] Merge pull request #165453 from helsinki-systems/feat/systemd-manager-environment
git bisect good 35619ce1e513fa044b341f62a633deaa458eed06
# good: [711906d8ec0d7a306973375bd40396cc33136cb2] wine{unstable,staging}: 7.2 -> 7.4, vkd3d: 1.2 -> 1.3
git bisect good 711906d8ec0d7a306973375bd40396cc33136cb2
# good: [e9d2785e6b2bccfeb5b23d1eb3c474d0877861ec] cppy: 1.1.0 -> 1.2.0
git bisect good e9d2785e6b2bccfeb5b23d1eb3c474d0877861ec
# good: [474f700b19782fd6bdaf28fe77627d8d991ee14a] Merge #166381: knot-dns: 3.1.6 -> 3.1.7
git bisect good 474f700b19782fd6bdaf28fe77627d8d991ee14a
# good: [f97a925ba30ae62216b4bd00ba182308b1951977] Merge pull request #165405 from SuperSandro2000/pyparsing
git bisect good f97a925ba30ae62216b4bd00ba182308b1951977
# good: [d5849352937a24110c5daa89fa8c062dc231ada0] Merge staging-next into staging
git bisect good d5849352937a24110c5daa89fa8c062dc231ada0
# skip: [c270defab79e46b4c98039b09ab6209d1a69ffb3] python39Packages.pycurl: disable failing tests, add SuperSandro2000 as maintainer
git bisect skip c270defab79e46b4c98039b09ab6209d1a69ffb3   #  error: builder for '/nix/store/nl2vwg5k1m1wldgnh5wch0qcbzirlxk3-mingw-w64-i686-w64-mingw32-9.0.0.drv' failed with exit code 2;
```

I still suspect the binutils update causes something, but we'll see.
