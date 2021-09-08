From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-unwrapped: 1.1.55.498.gf9a83c60 -> 1.1.67.586.gbb5ef64e
Date: Wed, 08 Sep 2021 22:02:28 +0000
Message-ID: <136374.c915603435@nixpkgs.nixlore.dev>
In-Reply-To: <136374@nixpkgs.nixlore.dev>
References: <136374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136374#issuecomment-915603435
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch @danielphan2003 ! Indeed I found the `xorg.libxshmfence` dependency to be necessary but I didn't find any difference between base `curl` and curl with overrides. I do see warnings:
```
/nix/store/59xrs3vrqp92agq2wgxjg7m6dpbx4aq7-spotify-unwrapped-1.1.67.586.gbb5ef64e/share/spotify/.spotify-wrapped: /nix/store/mwkin7s6cnc52c6ik9b16xkngpkzq5fn-curl-7.76.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/59xrs3vrqp92agq2wgxjg7m6dpbx4aq7-spotify-unwrapped-1.1.67.586.gbb5ef64e/share/spotify/.spotify-wrapped)
```
but switching on the overrides didn't make them go away and spotify still launches and plays music either way.

I pushed an update with the changes in https://github.com/NixOS/nixpkgs/pull/136374/commits/9d0e83d6af2ea38f6ee98db604b79b41c17af9d8.
