From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.playwright: set meta.platforms
Date: Sun, 12 Feb 2023 14:09:41 +0000
Message-ID: <215873.c1427043184@nixpkgs.nixlore.dev>
In-Reply-To: <215873@nixpkgs.nixlore.dev>
References: <215873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215873#issuecomment-1427043184
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On native `x86_64-darwin`:

```sh
[nix-shell:~/.cache/nixpkgs-review/pr-215873]$ nix-build ./nixpkgs -A python310Packages.playwright.browsers.src
this derivation will be built:
  /nix/store/zdxjpar970s2z1sfslcqc0ca7l3lqapx-playwright-browsers-base.drv
building '/nix/store/zdxjpar970s2z1sfslcqc0ca7l3lqapx-playwright-browsers-base.drv'...
Downloading Chromium 107.0.5304.18 (playwright build v1028) - 125.7 Mb [...snip...]
Chromium 107.0.5304.18 (playwright build v1028) downloaded to /nix/store/1sjxrdfc6yggl23radzjaadgy0nkkca6-playwright-browsers-base/chromium-1028
Downloading FFMPEG playwright build v1007 - 1.1 Mb [...snip...]
FFMPEG playwright build v1007 downloaded to /nix/store/1sjxrdfc6yggl23radzjaadgy0nkkca6-playwright-browsers-base/ffmpeg-1007
Downloading Firefox 105.0.1 (playwright build v1357) - 73.7 Mb [...snip...]
Firefox 105.0.1 (playwright build v1357) downloaded to /nix/store/1sjxrdfc6yggl23radzjaadgy0nkkca6-playwright-browsers-base/firefox-1357
Downloading Webkit 16.0 (playwright build v1724) - 57.8 Mb [...snip...]
Webkit 16.0 (playwright build v1724) downloaded to /nix/store/1sjxrdfc6yggl23radzjaadgy0nkkca6-playwright-browsers-base/webkit-1724
error: hash mismatch in fixed-output derivation '/nix/store/zdxjpar970s2z1sfslcqc0ca7l3lqapx-playwright-browsers-base.drv':
         specified: sha256-KtCkLgDvaVRlbVyhqfiWcx3kSYpKfGP5/DH4FQnnU3w=
            got:    sha256-TzprR95KHYBu9SruI4BgwCaqI7KKe3HuzgCO1A5YFiM=
```

Also, is it intended that there's no hash here for `aarch64-darwin`? https://github.com/NixOS/nixpkgs/blob/95b0856179ba4ac8ef21a5d82b34f6b97c17dd43/pkgs/development/python-modules/playwright/default.nix#L89-L91
