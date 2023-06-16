From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Fri, 16 Jun 2023 21:34:13 +0000
Message-ID: <211672.c1595340011@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1595340011
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you were waiting for complaints I think I have one with the variable fonts. They don't seem to work with `xelatex`. 

I got the following error, after expanding the steps to get more verbosity:
```
xdvipdfmx:warning: Invalid TTC index (not TTC font): /nix/store/y95rbj8y3jpzzddsafvdq6i6zf03xh70-noto-fonts-23.5.1/share/fonts/noto/NotoSans[wdth,wght].ttf
```
There is a [breaking changes announcement thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574) on discourse, which would make this sort of thing easier to find, it took some nixpkgs code spelunking for me to figure out what that error even meant and what was going wrong to eventually figure out a workaround.

For anyone else who finds this, my workaround was to use the Nerd Font version of Noto as that currently hasn't switched to variable fonts.
