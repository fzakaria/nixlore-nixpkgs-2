From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin derivation upstream sources missing
Date: Sun, 21 Jun 2020 13:34:32 +0000
Message-ID: <91062.c647129294@nixpkgs.nixlore.dev>
In-Reply-To: <91062@nixpkgs.nixlore.dev>
References: <91062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91062#issuecomment-647129294
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter the same problem.
The channel I'm using is `nixos-unstable`. It's currently on commit [9480bae337095fd24f61380bce3174fdfe926a00], whose tor browser version is correct (`9.5`). However, when adding `pkgs.torbrowser` in `home-manager.nix`, it still complains that version `9.0.9` not found when building.
Here is the termial output:
```
these derivations will be built:
  /nix/store/c2km5m46qqnwp4a3h6ps6hyxhi11cg64-tor-browser-linux64-9.0.9_en-US.tar.xz.drv
  /nix/store/31jj4s4cpbh7jxv95j5w1vq475dsk74r-tor-browser-bundle-bin-9.0.9.drv
  /nix/store/i1fgvhprabi0vp5zva0i7bha1bwyaq1n-manual-olinkdb.drv
  /nix/store/asgii47d0fa95kgy5pmp5nzlh6cvna5f-man-pages.drv
  /nix/store/4kr20796bf4lpf1n4pih0phgcja2872s-home-manager-path.drv
  /nix/store/bkfgg7cj943b24la9isqmcaf2h0p9apz-activation-script.drv
  /nix/store/7yyzhnn7df2d6y7vxkqwb8b4p2v9yk4r-man-pages-fish-completions.drv
  /nix/store/kr3hmz40i8nf4k9947dy0i6zldkra88s-tor-browser-bundle-bin-9.0.9-fish-completions.drv
  /nix/store/nxprmwd7f7z8q0mzq86vf4v75vx6crcm-shamrock-fish-completions.drv
  /nix/store/pihcjznkrfrhq3qp1anj7yc6swxgy2pm-home-manager-files.drv
  /nix/store/339dwrfylvhwgw3k12y4yj6jhi1psw33-home-manager-generation.drv
building '/nix/store/c2km5m46qqnwp4a3h6ps6hyxhi11cg64-tor-browser-linux64-9.0.9_en-US.tar.xz.drv'...
building '/nix/store/i1fgvhprabi0vp5zva0i7bha1bwyaq1n-manual-olinkdb.drv'...
Writing /nix/store/dv6iar5cksghb8ifm8w3rc3j0x5q6awq-manual-olinkdb/manual.db for book(book-home-manager-manual)

trying https://dist.torproject.org/torbrowser/9.0.9/tor-browser-linux64-9.0.9_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/asgii47d0fa95kgy5pmp5nzlh6cvna5f-man-pages.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download tor-browser-linux64-9.0.9_en-US.tar.xz from any mirror
builder for '/nix/store/c2km5m46qqnwp4a3h6ps6hyxhi11cg64-tor-browser-linux64-9.0.9_en-US.tar.xz.drv' failed with exit code 1
cannot build derivation '/nix/store/31jj4s4cpbh7jxv95j5w1vq475dsk74r-tor-browser-bundle-bin-9.0.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4kr20796bf4lpf1n4pih0phgcja2872s-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kr3hmz40i8nf4k9947dy0i6zldkra88s-tor-browser-bundle-bin-9.0.9-fish-completions.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/339dwrfylvhwgw3k12y4yj6jhi1psw33-home-manager-generation.drv': 1 dependencies couldn't be built
error: build of '/nix/store/339dwrfylvhwgw3k12y4yj6jhi1psw33-home-manager-generation.drv' failed

There are 122 unread and relevant news items.
Read them by running the command 'home-manager news'.
```
