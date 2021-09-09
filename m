From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fixup sandbox dns resolution failure
Date: Thu, 09 Sep 2021 21:23:47 +0000
Message-ID: <137197.c916446924@nixpkgs.nixlore.dev>
In-Reply-To: <137197@nixpkgs.nixlore.dev>
References: <137197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137197#issuecomment-916446924
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the build failures:
```
$ git checkout 0dfe034656fdf2e924f3163c25b60d6338fd2951
$ nix-build . --check -A nix.patches
checking outputs of '/nix/store/imvc9ngc7y68vi9ahvzlin9ds6pwi11n-5228.patch.drv'...

trying https://patch-diff.githubusercontent.com/raw/NixOS/nix/pull/5228.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  6456    0  6456    0     0  18340      0 --:--:-- --:--:-- --:--:-- 18340
/nix/store/hq620q0nsmdjbn0mmzblznqzkpzxkn28-5228.patch
$ nix-build . --check -A nixUnstable.patches
checking outputs of '/nix/store/b1dp6q3r16mvs5hy7js835y4700z1pnl-5224.patch.drv'...

trying https://patch-diff.githubusercontent.com/raw/NixOS/nix/pull/5224.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  6757    0  6757    0     0  14468      0 --:--:-- --:--:-- --:--:-- 14468
/nix/store/qnf0304vg8l214kw1b2lq94s707l111m-5224.patch
```
