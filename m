From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uqm: fix build
Date: Sat, 19 Sep 2020 09:56:45 +0000
Message-ID: <97919.c695193142@nixpkgs.nixlore.dev>
In-Reply-To: <97919@nixpkgs.nixlore.dev>
References: <97919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97919#issuecomment-695193142
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error without the libpng patch:

```
_GetCelData: Unable to load image!
Gfx Driver reports: Failed loading libpng16.so.16: libpng16.so.16: cannot open shared object file: No such file or directory
```

uqm uses SDL_image to load the images and apparently SDL_image [locates the appropriate libraries dynamically](https://www.libsdl.org/projects/SDL_image/release-1.2.html). uqm build never refers to libpng directly.

Looks like adding `-lpng` to `NIX_LDFLAGS` works too.
