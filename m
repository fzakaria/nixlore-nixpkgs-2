From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Mon, 10 Jul 2023 03:11:51 +0000
Message-ID: <242091.c1628018060@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1628018060
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also on Nix 2.15.1, testing with 2.16.1 give the same error.
```console
$ nix shell unstable#nixVersions.nix_2_16 -c zsh

$ nix --version
nix (Nix) 2.16.1

$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/986caf51a8#davinci-resolve
error: builder for '/nix/store/gg4zdpkqb69x3sn0ydg4i53paapzd50x-davinci-resolve-src.zip.drv' failed with exit code 3;
       last 1 log lines:
       > curl: (3) URL rejected: Malformed input to a URL function
       For full logs, run 'nix log /nix/store/gg4zdpkqb69x3sn0ydg4i53paapzd50x-davinci-resolve-src.zip.drv'.
error: 1 dependencies of derivation '/nix/store/9v4fmg8b2n7pn282bvnz4ryrd8s9y1p0-davinci-resolve-18.1.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w9rqbpn1x5m4m9fv89xd8bmj8dcjdvxz-davinci-resolve-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yj1lgbqz5188zm2bc5ffzznvzlzs5xhz-davinci-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8pc064agdhr5pzrfmzfpvl3jqyipijyq-davinci-resolve-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nbgi6pb44qdimpqs3znsfqaga45pxlby-davinci-resolve-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q82i2hgglpcgbhi73w5pdx19viqgl4wi-davinci-resolve.drv' failed to build
```
